# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.160.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-160-0-darwin-arm64.gz"
      sha256 "8efb57a4b26ae841c2006bfc2023290379550c21d80316a67c7b7a8bda1ece86"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-160-0-darwin-amd64.gz"
      sha256 "596d8871afc5a492cac341980c47f3420fff020978ec80ebf6be1a94fc81980f"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-160-0-linux-arm64.gz"
      sha256 "7a4620d9ee9a1a51e6307a7c62b596eed0bfb5d14d3956058c2308e9094c6ef0"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-160-0-linux-amd64.gz"
      sha256 "cabbeeb527c597befd3037f8c83a5ddf313ceacae1312072d7b1ee50aed790f8"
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
