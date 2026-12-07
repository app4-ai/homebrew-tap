# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.164.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-164-0-darwin-arm64.gz"
      sha256 "fa12c4004e343e828ce7179c983a82bbb402d312c376f4daa518814c25cbe916"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-164-0-darwin-amd64.gz"
      sha256 "ee364251b7f22ad6cee8aa928a468ddd1bf2c40cc4ffb8fe2ea0004ee51d90cf"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-164-0-linux-arm64.gz"
      sha256 "d42898dce5f0d484815677a98435603e1e673963b7024272d3d63c50316a3659"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-164-0-linux-amd64.gz"
      sha256 "f6c08676ff275203280269869291b75fb0cc6dc5ea8707ef8c9015396db348e5"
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
