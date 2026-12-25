# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.183.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-183-0-darwin-arm64.gz"
      sha256 "4396c79fec9e494dc46d0f90bb132abef21ce072202990e29e78ec8143a402cf"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-183-0-darwin-amd64.gz"
      sha256 "eafcf6b9e19390034670dc772897ce90ec41c605a8009ce21c37f619ca00e3c7"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-183-0-linux-arm64.gz"
      sha256 "2067b4f1643fc3516e7d37eb278cde083bb5a31d55f44aa23565c2ecf9147585"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-183-0-linux-amd64.gz"
      sha256 "3e5956ccad60e46946d97afe733873f7ac883ad1f382626134c6ea212a1dfbeb"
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
