# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.184.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-184-0-darwin-arm64.gz"
      sha256 "583ee2775c8cca1bf8fca67b97b7ee8d9265f509a1e2c63bc5bf4b0067c79c4a"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-184-0-darwin-amd64.gz"
      sha256 "e9aa77710bb01cf03ca0c142171fe5753b7aee328d83d7fb6990038f8f627efc"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-184-0-linux-arm64.gz"
      sha256 "d5091be5f777985a1978cb4e94f556f4fce1a8d9e05123938b62f65547088065"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-184-0-linux-amd64.gz"
      sha256 "81469be9000bd5c44e634b1d3d096afae43c98be0ccd56233f44103df279b33d"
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
