# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.186.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-186-0-darwin-arm64.gz"
      sha256 "7a94b87ca38066c697b3f207baa5fca4b1244a465355a0862ea8a9b3b7e0f066"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-186-0-darwin-amd64.gz"
      sha256 "e6e1c796579ec029eb22af2045be52788c0b5a58a8358902e3529ff3e99b8241"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-186-0-linux-arm64.gz"
      sha256 "27984e34e46a0387992f492ce27fbf3c4061baa8bb1da927e6747e6adb47ff1b"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-186-0-linux-amd64.gz"
      sha256 "bee384b7944a83cbe23b7021a6009a2be46b3842010387dfb1c6dd6233e1e18b"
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
