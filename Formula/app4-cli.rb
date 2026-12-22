# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.181.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-0-darwin-arm64.gz"
      sha256 "236cae6452414c340760c4d56d8b76979abe480fb2712a5259d012865a13bad9"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-0-darwin-amd64.gz"
      sha256 "8dcbb31b40973be7f2b5c79b0312e464bb7e30809d3953801ae76fa2fdc501e1"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-0-linux-arm64.gz"
      sha256 "4b06558b1a70d22881edd53721baeace04153bd7373b9113751e0834e18ab4e5"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-0-linux-amd64.gz"
      sha256 "d9f86f41234e3e54dba08bd9e042a130d1d86047210018fa21103a968b407a20"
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
