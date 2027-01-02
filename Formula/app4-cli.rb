# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.192.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-192-0-darwin-arm64.gz"
      sha256 "92673f1929d7eb4ebd7b72efd0ec476a0ce8f04a8391778a1dcb3a1a8b105e25"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-192-0-darwin-amd64.gz"
      sha256 "88c42e9587080fd84594c17a61e57d90ef1d1b11268a01dc45fd47e2933099a2"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-192-0-linux-arm64.gz"
      sha256 "2b28e4a747b5897d85b17c4cce10dca61ff4bbab759ee17d36c5f40ee0dbbc0f"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-192-0-linux-amd64.gz"
      sha256 "68d270a09e869edf2f2024bf4238de33f32a31ad7484ab29c084d71f8839b283"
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
