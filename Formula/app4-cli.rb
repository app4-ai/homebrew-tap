# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.155.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-0-darwin-arm64.gz"
      sha256 "45d017ce817c6e89f3350bdc4a8d4ea83e6c62b5002327523ebd24d78a7a5122"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-0-darwin-amd64.gz"
      sha256 "d3d72c51ec6297dedf5d085184bfc2df27dbb6e46258aa6a6033eed962cff7d2"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-0-linux-arm64.gz"
      sha256 "e6489fded2aa261aaf501b8686e7ee32a7acf60c7114107686ab0001f3425300"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-0-linux-amd64.gz"
      sha256 "17f21de388b5292a79fa65919e11db71ea60c140048c9a5b381aaf1c87d3f4d8"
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
