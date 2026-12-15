# frozen_string_literal: true

require "download_strategy"
require "json"

# Download strategy for GitHub Release assets hosted in private repositories.
#
# Resolves authentication from HOMEBREW_GITHUB_API_TOKEN or Homebrew's built-in
# GitHub::API.credentials (which also supports `gh auth token` and macOS Keychain).
# When credentials are present, looks up the release asset via the GitHub Releases API
# and downloads it with `Accept: application/octet-stream`.
# When no credentials are available (e.g. if the repository is made public), falls back
# transparently to the standard unauthenticated CurlDownloadStrategy.
class GitHubPrivateRepositoryReleaseDownloadStrategy < CurlDownloadStrategy
  GITHUB_RELEASE_URL_REGEX = %r{\Ahttps://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/(.+)\z}

  def initialize(url, name, version, **meta)
    super
    parse_url_pattern
  end

  private

  def parse_url_pattern
    match = GITHUB_RELEASE_URL_REGEX.match(@url)
    return unless match

    @owner = match[1]
    @repo = match[2]
    @tag = match[3]
    @filename = match[4]
  end

  def private_github_release?
    !@owner.nil? && !@repo.nil? && !@tag.nil? && !@filename.nil?
  end

  def github_token
    return @github_token if defined?(@github_token)

    token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s.strip
    if token.empty? && defined?(GitHub::API) && GitHub::API.respond_to?(:credentials)
      token = GitHub::API.credentials.to_s.strip
    end
    @github_token = token.empty? ? nil : token
  end

  def resolve_release_asset(timeout: nil)
    return @release_asset if defined?(@release_asset)

    token = github_token
    api_url = "https://api.github.com/repos/#{@owner}/#{@repo}/releases/tags/#{@tag}"
    result = curl_output(
      "--location",
      "--fail",
      "--silent",
      "--show-error",
      "--header", "Accept: application/vnd.github+json",
      "--header", "Authorization: token #{token}",
      "--header", "X-GitHub-Api-Version: 2022-11-28",
      api_url,
      timeout: timeout,
    )
    unless result.success?
      raise CurlDownloadStrategyError.new(
        @url,
        "Failed to query GitHub release #{@owner}/#{@repo}@#{@tag} via API. " \
        "For private repositories, export HOMEBREW_GITHUB_API_TOKEN=\"$(gh auth token)\" " \
        "with repository read access.\n#{result.stderr}".strip,
      )
    end

    release = JSON.parse(result.stdout)
    assets = release.fetch("assets", [])
    asset = assets.find { |item| item["name"] == @filename }
    if asset.nil? || asset["id"].nil?
      raise CurlDownloadStrategyError.new(
        @url,
        "Release #{@owner}/#{@repo}@#{@tag} does not contain asset #{@filename}.",
      )
    end

    @release_asset = {
      url:  "https://api.github.com/repos/#{@owner}/#{@repo}/releases/assets/#{asset["id"]}",
      size: asset["size"]&.to_i,
    }
  end

  def resolve_url_basename_time_file_size(url, timeout: nil)
    return super unless private_github_release? && github_token

    asset = resolve_release_asset(timeout: timeout)
    [asset[:url], @filename, nil, asset[:size], "application/octet-stream", false]
  end

  def _fetch(url:, resolved_url:, timeout:)
    return super unless private_github_release? && github_token

    token = github_token
    ohai "Downloading from #{resolved_url}" if url != resolved_url
    ensure_no_insecure_redirect!(url: url, resolved_url: resolved_url)

    curl_download(
      "--header", "Accept: application/octet-stream",
      "--header", "Authorization: token #{token}",
      "--header", "X-GitHub-Api-Version: 2022-11-28",
      resolved_url,
      to:          temporary_path,
      try_partial: false,
      timeout:     timeout,
    )
  end
end
