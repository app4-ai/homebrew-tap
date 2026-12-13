# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.174.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-174-0-darwin-arm64.gz"
      sha256 "89123495728a9c0886838470fc6458168db376c203c190a87a17b61b8b2ad713"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-174-0-darwin-amd64.gz"
      sha256 "4cefac9fb229bd24be05f3a7898e2b1029cdb2c17b2193523fdb54af29a281a7"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-174-0-linux-arm64.gz"
      sha256 "f0c55d03b32d1639c5eca491df126206045604ad87c916a558412cd1cce0a06f"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-174-0-linux-amd64.gz"
      sha256 "2fdf5311f72f115a7e84297fd996c10c0e2c65338711cb734e255dc4232f6eb0"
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
