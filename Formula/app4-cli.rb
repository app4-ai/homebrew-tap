# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.158.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-0-darwin-arm64.gz"
      sha256 "1fe836e72838c2241b8ad7ec3ba4a6e1f38a0ddab09f1147c0d4000fe5978646"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-0-darwin-amd64.gz"
      sha256 "55c52c277e3188de468ee0355762fe0d12f9f3902ded33d8eda49563397817f3"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-0-linux-arm64.gz"
      sha256 "2547689862fe0d6d74194a129885b18880c18bd4ae31cfaf8b4226d23098df93"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-0-linux-amd64.gz"
      sha256 "3212bae5de1f635286547f22061d60a5fcca0b284c57f61e24a99faab28ed151"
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
