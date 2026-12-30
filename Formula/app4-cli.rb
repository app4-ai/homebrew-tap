# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.190.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-190-0-darwin-arm64.gz"
      sha256 "6536c988d5379baf21e0b62d2ab2e58cf0477b3dbdc4d4b1a053a6c5c98f3b81"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-190-0-darwin-amd64.gz"
      sha256 "055041e6c730be4e8cdb431bab7cc23fb219888516bd0b5b4803bb009ace6845"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-190-0-linux-arm64.gz"
      sha256 "6698314025c041fc1616a08c1eeb0b7e0b6730ba3fc59c61c26549b362d1d167"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-190-0-linux-amd64.gz"
      sha256 "412c8416053f28763cad2e40de3134fee77173fd90a5439979f01caab989bf7f"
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
