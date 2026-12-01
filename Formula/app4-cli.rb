# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.153.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-153-0-darwin-arm64.gz"
      sha256 "754ef3f298d837f6d22a516b185bfca1fe17b0a4b7e0db06a58ce5159399d8b4"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-153-0-darwin-amd64.gz"
      sha256 "f3584ff4fb41557618831b733f3d75ab1797773549d0af31d1e8229783256294"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-153-0-linux-arm64.gz"
      sha256 "968bab6de3178480d46836fe04f562ac150d69190c205010a27d7dd0a95e2790"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-153-0-linux-amd64.gz"
      sha256 "e1ef8c2458a92bb0a9f5ed80ba7387cc625d3d832a51ed03544c949ed7038037"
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
