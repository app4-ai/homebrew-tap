# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.155.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-1-darwin-arm64.gz"
      sha256 "7ba9bbe898a65a448419f83b5b7ced240a428b45c458d32640c832560b7028e7"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-1-darwin-amd64.gz"
      sha256 "b155a696b6db34716d56a16e2b4b5abbf24ec52b4a16ad74bdbccdea97c56910"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-1-linux-arm64.gz"
      sha256 "2781a979e5560e7e160626dfe41ae3d4242b28934e8aa226719399dfaaf96dd8"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-1-linux-amd64.gz"
      sha256 "89e6bc1606f134c2edd64084802c3f8bb1ac0c680b797c0965819d30a16c7fac"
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
