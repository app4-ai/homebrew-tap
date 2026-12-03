# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.156.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-1-darwin-arm64.gz"
      sha256 "0aac496134dc1b5556cbd3c3843db9efdea8e97d667d16578d24a8b735f8f170"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-1-darwin-amd64.gz"
      sha256 "96ee236752647ce98d5adf42de40a1215aca36e864f5eac2b3dc7bc8107765be"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-1-linux-arm64.gz"
      sha256 "84150e0724e39defcc06ba4486473612366f0f31d3950ee8be58c25bb6d91028"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-156-1-linux-amd64.gz"
      sha256 "3584b91512ac39f23637ac554e6c0e0e010a1a48e6a074ab9e095654fca56f35"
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
