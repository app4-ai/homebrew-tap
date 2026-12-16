# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.177.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-177-0-darwin-arm64.gz"
      sha256 "1467a7b90a89752496e51c84addd5b862defe348f65794e725417c914a8263f0"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-177-0-darwin-amd64.gz"
      sha256 "710a8fcd9bfd8e5cef5446f8139b576966f7a7e9a9a4e34e17256da0d7fd8166"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-177-0-linux-arm64.gz"
      sha256 "119db7632049cd8f71ad7ecae803e969f674941ec1af4f661e8cfc8d3160528d"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-177-0-linux-amd64.gz"
      sha256 "5d9da5579ef59301dad59f06f1b70260588b52a6d7f6e88e74126d2e53b1f573"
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
