# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.171.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-171-0-darwin-arm64.gz"
      sha256 "af883454ad8ec89e9c05b4ac89af98760209cc934aca989ca947e359293478d9"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-171-0-darwin-amd64.gz"
      sha256 "ddcfc872872f07417848d3105fb64521ce0f137fc6d211fe44ca1e51d23b5541"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-171-0-linux-arm64.gz"
      sha256 "55c2e9b09d3db680607036e68876ab9a456b0a3590c976c2c1c470555cdda4bf"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-171-0-linux-amd64.gz"
      sha256 "385844a7ba1db9f24f8c2d0dde35677493c4fca5bf6faad21e3d705cf647157e"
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
