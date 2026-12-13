# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.173.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-173-0-darwin-arm64.gz"
      sha256 "48176128a1b92e63e330e1a322771e1e94c45011225d211cf70396aef862b44a"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-173-0-darwin-amd64.gz"
      sha256 "6830bd0d7d2044b0c1c3cc61c901ecf1886555502d6c39fcad120a3ae7235479"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-173-0-linux-arm64.gz"
      sha256 "a7d2e5d9dbc9c84b61f6306d8b3e156c247fac12b9ecf246f85e824e8102af51"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-173-0-linux-amd64.gz"
      sha256 "82455cadc9f314b29095e6606c10ae77c17409f754e47a4bc208df8439b99b2a"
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
