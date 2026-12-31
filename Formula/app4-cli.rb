# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.191.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-191-0-darwin-arm64.gz"
      sha256 "a852337d1e8e3465e4dc01206f5a609818b782e79e52a877517efdd5fd0f6df8"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-191-0-darwin-amd64.gz"
      sha256 "cb4e853a2a7ec3a91bad45d071245d2f2863a8db1865095d46bf0f49fa1a2b41"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-191-0-linux-arm64.gz"
      sha256 "9438d7a7fbf4184725eb066f6238668e077cba21e055a7b7122c092784169267"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-191-0-linux-amd64.gz"
      sha256 "d507fb85ac48073e6ac77cd8690685c5f691779f27786f9f5336da8653b4f150"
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
