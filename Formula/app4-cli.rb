# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.157.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-157-0-darwin-arm64.gz"
      sha256 "04eb6211b40485d954fb1f4c4f0bfef4e07491071d1e9b284dee57e4cd5505e1"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-157-0-darwin-amd64.gz"
      sha256 "e8b8b1ffc9f895c2a45801ea16974e3644758ddb4ff42e1ed65fbd6a1976d3fe"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-157-0-linux-arm64.gz"
      sha256 "431ca8ce72328d878b4484f9c09902b4794b03bcc5b97cfbad5f8ed719a7e2e7"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-157-0-linux-amd64.gz"
      sha256 "0de2c6175179b1d8d45b2290984a2f652388bde708fc66a45b4ce264a6319ece"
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
