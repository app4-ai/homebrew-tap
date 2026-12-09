# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.165.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-165-0-darwin-arm64.gz"
      sha256 "27c3f166433e478184d257661a4f99984c7bb0278307b946e1ee3c32e6dc1bda"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-165-0-darwin-amd64.gz"
      sha256 "c1b9f5f91df32cc8ee85d4cb58762e667f898ab8e83000ca93dd0ce3912390c7"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-165-0-linux-arm64.gz"
      sha256 "b0c74d6ebc9f8aef38abebd5a551619fc87e68d77c427a85243a5dd7d1011c0a"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-165-0-linux-amd64.gz"
      sha256 "dfa63eeffa92fded156ecf0d30d78cf39d399ccef5034048d8c68b4a817d9837"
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
