# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.158.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-2-darwin-arm64.gz"
      sha256 "f4a8e3d052d6772ffce4837fbf3079acb95e13c37a9a2480fc144f08b2f58522"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-2-darwin-amd64.gz"
      sha256 "1d20f10a9586a223198939e507bf92f5980df875013391c33ecf45dff9245240"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-2-linux-arm64.gz"
      sha256 "8a981d529b4ebd26090718591e8b0ff3040604418e2cbbdca4cef55332785c4e"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-2-linux-amd64.gz"
      sha256 "91c0666c818c6346cc36e37f2ce2eaaae10c861266d4616188f8b24cbf83d609"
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
