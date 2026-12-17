# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.178.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-178-0-darwin-arm64.gz"
      sha256 "c10f6e7d247cc159b238ad7bbd452ff67fa39f3b4a9d98418ea90814fd0f0cff"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-178-0-darwin-amd64.gz"
      sha256 "60cb345f7cce087337af3219a5cc7c54b46121fca9df73c2c2c4c94c7a5ae5f3"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-178-0-linux-arm64.gz"
      sha256 "e8941397b017fbb552e10a79bdb9c6006372bf3133c04210f430e7d990c9ca18"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-178-0-linux-amd64.gz"
      sha256 "9b9014d1b1fe561d2d8cf368d9468c1a87b4e805fa0ca5984862bfa26dc0cb8f"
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
