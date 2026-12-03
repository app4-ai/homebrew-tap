# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.157.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-157-1-darwin-arm64.gz"
      sha256 "ae5ed9d2e0727496835e8db01e5f99120d11cb31df610e6f983c7a89cbf6beb6"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-157-1-darwin-amd64.gz"
      sha256 "1d73fdc719928644e8e7b678c62f448814a41dff438e645aea22469a60946965"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-157-1-linux-arm64.gz"
      sha256 "c84ec7728cfcd55e66c35746a17712e1bb34d365069ab90bf58007f6432eb3b9"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-157-1-linux-amd64.gz"
      sha256 "2eec07e5b82d49c8b7f7bbdd294451e228a2eeddd0df2fd23e81c89733d1b703"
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
