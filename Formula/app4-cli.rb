# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.156.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-0-darwin-arm64.gz"
      sha256 "96da65c2c620e3c6108062c5612bdf261cdee27611886bb409d6acd9e2bf0250"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-0-darwin-amd64.gz"
      sha256 "fe2e8f6967d5d3fbb5d81988985e4dbb23d46dbcc32852fbcf04a60b4343c5fb"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-0-linux-arm64.gz"
      sha256 "fd7a6a42d74bb9cd3e596b810c535564cc5a35c3d56a1bfa43e0fc45f901165a"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-0-linux-amd64.gz"
      sha256 "a513e8baebb33c3bffec48e54c087ef298942f43a0bc4abfbc41770f0405101e"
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
