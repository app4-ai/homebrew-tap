# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.179.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-179-0-darwin-arm64.gz"
      sha256 "804447bc8cc27514b2b06a6d90238fbe6c3dabc837be2735e8efc315176b2db9"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-179-0-darwin-amd64.gz"
      sha256 "f7e8962f08822e875d57566645733feed06b5ace3a94b265704c3c4e88d27f97"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-179-0-linux-arm64.gz"
      sha256 "2b84e89844ac5d3851ad528b151ef66b5820ea502446a32f5259bc3a7b26a1d3"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-179-0-linux-amd64.gz"
      sha256 "b2c2d1a4029a1f5e1efa878d62dacfed55cf1a3983b85c8982a2fb825464df33"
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
