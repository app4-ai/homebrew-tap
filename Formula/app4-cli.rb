# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.156.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-2-darwin-arm64.gz"
      sha256 "b86783e18e23a96eef25cc055263667d1ac96a1418f114c54a8e6b1010566778"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-2-darwin-amd64.gz"
      sha256 "db99eb33d07598865be98677d5f2e934978851edabade6641df87eba77d504a9"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-2-linux-arm64.gz"
      sha256 "dc4cb94c61399b723692cc26c814a8797c9438df1d69ec39cf2bd7a26df823b5"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-2-linux-amd64.gz"
      sha256 "d388d9cac3d32ded3c53a6376cf5c72d46c509fed4029edc1aecf7b237924125"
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
