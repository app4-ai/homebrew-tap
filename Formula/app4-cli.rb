# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.181.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-2-darwin-arm64.gz"
      sha256 "1bbba6b2e4d816d84c38723435d6a5fa5116a52de3c4fc616730b7fa7321a63b"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-2-darwin-amd64.gz"
      sha256 "28b89be0e9bddc9c5dc1db83402f9db4ff11464491a8f5e826a1a01807d00062"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-2-linux-arm64.gz"
      sha256 "42b9a33f8ae390363d3130d3d1a2c25a7a3c78584a31fd7c591c5142f570f69e"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-2-linux-amd64.gz"
      sha256 "dfb669e15dd8459423811b99f6bed1776c38cd77c9794a6bfa11a7d449ba43f4"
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
