# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.175.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-175-0-darwin-arm64.gz"
      sha256 "d6dfcf16f8a7ec5c14421aff59918adc450f98810a6b1738660c1bd4fd5507b6"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-175-0-darwin-amd64.gz"
      sha256 "9412671f8f2d4cc265a37ffa64a1d311b00c28a32fc133ac47277ec8bf0efdbc"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-175-0-linux-arm64.gz"
      sha256 "29f5c9e9ee23a5be18703e9f3df2dc8f385c3b79c4d4a7bbdde1f692dc4f7b1b"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-175-0-linux-amd64.gz"
      sha256 "348358a1fdce00de92a72c59f76b850767c6460edaff16f3af6c316e43fb8453"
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
