# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.170.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-170-0-darwin-arm64.gz"
      sha256 "93cf837924a8f64071f3af1a64f38baf63caceba115c0834831d33e6df2ba918"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-170-0-darwin-amd64.gz"
      sha256 "6f85f3f803667582d2d642aedbc3201bc6f08ad51e8f19b414c8df209c382936"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-170-0-linux-arm64.gz"
      sha256 "defb71ea94ad1b985f4ee51587a85448f60f4319ab24b499c9d7cd285968d3d3"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-170-0-linux-amd64.gz"
      sha256 "b9fc49c5fb1d89c0e98558351a67f3a3b12fbf277a2f27f66bb9af8916416f9c"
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
