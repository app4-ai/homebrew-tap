# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.180.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-180-0-darwin-arm64.gz"
      sha256 "08f3610835ede98f1db904e4588d33f0cc1a70d1031dce4da129ab93286b3bca"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-180-0-darwin-amd64.gz"
      sha256 "71d0b02f111abbdda761c451ee1482eb3307d59b1ff2f4daf0f3055485e1964b"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-180-0-linux-arm64.gz"
      sha256 "d02e72efea85e6522ec90a3e5b91c026625d349e2383648fca0471c73c1d81d2"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-180-0-linux-amd64.gz"
      sha256 "b6c8eeabce243070f7f65022179929faa250676821223da9da885ca600e282d0"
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
