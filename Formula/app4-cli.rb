# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.176.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-176-0-darwin-arm64.gz"
      sha256 "e94f9224d497e66a37c5aecaa30654dec53701f08e935c66e91c472959a57cd5"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-176-0-darwin-amd64.gz"
      sha256 "c15cb139ded9156ac7bd300ab40b10abf6377e4f4fb373cf6ae6842688f3f60c"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-176-0-linux-arm64.gz"
      sha256 "11cc1008fee15bd714d6e6d5e5261a8639256b8b693d7158699d5f514c023d3c"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-176-0-linux-amd64.gz"
      sha256 "3781b61122d829b1eb5791cc7edde05fdc31c3abc970dee6a42df0cb088d2af3"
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
