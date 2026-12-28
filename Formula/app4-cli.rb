# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.187.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-187-0-darwin-arm64.gz"
      sha256 "597736d49b337ea8310d595d097bd2a1b7009c1d8935c2dd05ea4c0685062e94"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-187-0-darwin-amd64.gz"
      sha256 "8127acc732b4ca0db2b6a255f2eaf7f8df4c5be32fc247daa8e0c6a2ac0b4c16"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-187-0-linux-arm64.gz"
      sha256 "3bbe9b56827f8b56bbb678933b7c3f3ac5d459ba3025653ffcde4b9b10c3aaac"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-187-0-linux-amd64.gz"
      sha256 "cad641d3bae65d11e247713d9ae1f666c1d3efa46b3d5e7bb3add928c55c6c86"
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
