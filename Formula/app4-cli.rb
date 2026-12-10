# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.166.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-166-0-darwin-arm64.gz"
      sha256 "0f75b7b4c0b26465e5e7de921404bafe6268c910eb886ebe44b21c839587d656"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-166-0-darwin-amd64.gz"
      sha256 "0f3b341932c9bcdd898d811dbdead4080ae684ac05813825c5c9e6b5470dd60f"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-166-0-linux-arm64.gz"
      sha256 "437e3392c1ed66ace69308b04b3489490af2d0a5ded0a106da26a97ed7001917"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-166-0-linux-amd64.gz"
      sha256 "c8d8ef4b015f6d7ec7f314eacc69ef32d8f2732f1ca2bc4cf349a4d510e72986"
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
