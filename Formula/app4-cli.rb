# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.162.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-162-0-darwin-arm64.gz"
      sha256 "1acefd45e6e8186be95b065c2d763257685ef25e0d5c2d6fa124b3f94ae33478"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-162-0-darwin-amd64.gz"
      sha256 "cbe284ca68536f22c02e27a085e4157e683d4ecec6f96bbc2d696f09eb2f2f1c"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-162-0-linux-arm64.gz"
      sha256 "26586dc074e9593a151aa799dafe35a56ddd3d5abe2bf02afe608a5dface56c8"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-162-0-linux-amd64.gz"
      sha256 "000b20d4ea696e3287c7f643f532d85a984fdbfde0722b5eefe691b793c2bc94"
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
