# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.154.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-154-1-darwin-arm64.gz"
      sha256 "e7a39b9d9718760c2866e893e97b2d5806f10572d812323475174da0b35a86fc"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-154-1-darwin-amd64.gz"
      sha256 "2731030538234a94cb0f361bfa931784a8b1c858577fe4308eb2e91256ff69a9"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-154-1-linux-arm64.gz"
      sha256 "eb0948e38327b09dda348ce5adbe3a1f4cc352c571eb99904bce6e3a1a88b3b8"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-154-1-linux-amd64.gz"
      sha256 "0aaa00435e4903c51575619c27c289deb0fee9c670adf3907f6cc53b277046be"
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
