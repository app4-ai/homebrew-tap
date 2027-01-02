# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.193.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-193-0-darwin-arm64.gz"
      sha256 "a84853d400a59dfcb554b96fd5c03818eeddb695342b26ab32f75130aff79913"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-193-0-darwin-amd64.gz"
      sha256 "e8ac120acd1b1f408c1d6d57cefdd9806d25c4633939a4f808f5b9175c45e7e0"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-193-0-linux-arm64.gz"
      sha256 "54578a90a8f3e03c1cde71216a71f7df25cc632bde6ba68a9e8e17021cab8539"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-193-0-linux-amd64.gz"
      sha256 "420926cedc68bdf03626b78d94411efe0f4286761b9c401db6b8fc9ea2c2bfcc"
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
