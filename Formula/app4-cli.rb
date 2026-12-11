# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.168.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-168-0-darwin-arm64.gz"
      sha256 "b6fffd6cbb33c02ea2fa1ebecab710836e3b3cc3a74ca39a1ba3932fa22834d3"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-168-0-darwin-amd64.gz"
      sha256 "145493f6b9559738e06dae989942572e9d090ed78a78038ccd6029e48b83c081"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-168-0-linux-arm64.gz"
      sha256 "755f85217c12474d3cb554b02cbd1ef31b6a8623a5684d3bd2cd87f1312fe66f"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-168-0-linux-amd64.gz"
      sha256 "4251ff3c2eeed1dcd6185dfdb47f23c1e19c0969217db149ae47057ed858febf"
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
