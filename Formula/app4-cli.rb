# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.185.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-185-0-darwin-arm64.gz"
      sha256 "da8c49543706b5d1fabb110081b2c4a2395e7c943ab4a6191a3032951ed62b48"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-185-0-darwin-amd64.gz"
      sha256 "d98a9aeea37815106155ab8745dc718217a24c0c93587725e9c6256f023c8e1d"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-185-0-linux-arm64.gz"
      sha256 "102ad3b236f8a51380409942844def59d5975ed7756eda8b9444ea227f2a9765"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-185-0-linux-amd64.gz"
      sha256 "ecc42081230d49e2eebcd0ab0cae66f697f5127e5f50aba24965b31cb96f6672"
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
