# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.181.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-3-darwin-arm64.gz"
      sha256 "1240297e26062536046ca1b34b7c4d312650b6d3f6481d32750e9e9331c14d10"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-3-darwin-amd64.gz"
      sha256 "b76bd699271e005300a22bbbd588d5822256e1e110a73da14c3db6ff9cb17a7d"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-3-linux-arm64.gz"
      sha256 "5a10d5400c96fb3ad4028799278dd8852b5fc0b0d7d282e54dd781cf025e2a5e"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-3-linux-amd64.gz"
      sha256 "d37996134be630f5b99948516b10c4b6308fa4796890f7dd2a31140b532fa603"
    end
  end

  def install
    # Homebrew gunzips the download; the remaining file is the bare binary.
    bin.install Dir["app4*"].reject { |f| f.end_with?(".gz") }.first => "app4"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/app4 --version")
  end
end
