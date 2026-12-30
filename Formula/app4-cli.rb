# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.189.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-189-0-darwin-arm64.gz"
      sha256 "669a1ef4469c368718c82b80f9745e91fe78952b26863281900be280e8684254"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-189-0-darwin-amd64.gz"
      sha256 "0ec6c51c3f5776f240454220140aa809890fba166eb7ca1ade879af791149b0d"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-189-0-linux-arm64.gz"
      sha256 "05816b7342a55052cd4d27d88c5a3f97f831d0745dd49b2fe6e21f9ab7502e38"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-189-0-linux-amd64.gz"
      sha256 "7372fc61dcec702abb3b4b5ac11c3a1d35e11eaa3aca035e3f58e2311c0bb08d"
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
