# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.161.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-161-0-darwin-arm64.gz"
      sha256 "381b3c198f27d5321ff361d4624e84d7c5e85a40c7fc46b54e491b2387eaf9df"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-161-0-darwin-amd64.gz"
      sha256 "a6f2c38808ba65c3fade9d57d8003467bd455afcd2759b8ec719ff7da0091657"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-161-0-linux-arm64.gz"
      sha256 "56a8ab14d77d38e5fc4aa32c95c85d995027a013bcfd25272dcb6c911f3873c0"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-161-0-linux-amd64.gz"
      sha256 "8dfc905198de989035f3c16aa2b35acaea84b8a804c94ce959d6cdd5d0d6121d"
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
