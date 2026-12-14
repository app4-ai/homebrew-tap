# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.175.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-175-1-darwin-arm64.gz"
      sha256 "ac91438bff466795db5236b448bab5565a76ea7563baa2bd128265053688e23f"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-175-1-darwin-amd64.gz"
      sha256 "8ca8191a6d1a6f9144cffd507199172b63332432728f0a3356f7d5e4dc546abc"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-175-1-linux-arm64.gz"
      sha256 "5fd383e3af120626aaebfdfeb8f16a852dc7f840f00363197b36fda520b47bc8"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-175-1-linux-amd64.gz"
      sha256 "6463f91fcb5f80f229e418dda1568d9ba1c789258c5ea4cb9413cb1757423ea9"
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
