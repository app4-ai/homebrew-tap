# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.159.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-159-0-darwin-arm64.gz"
      sha256 "a599e60328d5dd4f00dbae4d185e9b9a505f298d3aa688ab0dff984145497034"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-159-0-darwin-amd64.gz"
      sha256 "21454c0055785c7d3f74e135bab1000f2ac722983db3a8609c9a60ca68ea7e13"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-159-0-linux-arm64.gz"
      sha256 "39b290f569a203bf90fcff3306227d831428af489aeb27772c08df3d0e350ff8"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-159-0-linux-amd64.gz"
      sha256 "28cae661cdc240fb7895660f52e14705d26ba8abeb3500f4fd840ce5e17bff7c"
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
