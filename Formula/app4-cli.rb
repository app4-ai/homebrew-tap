# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.181.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-1-darwin-arm64.gz"
      sha256 "6e2e53681d333e8d61d4c886db56bdb0845b2453199a94683106f493fc7b5a58"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-1-darwin-amd64.gz"
      sha256 "446e1336889c738bb49b327aedf9ccf933dde9f63941c0145525b1294c83581a"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-1-linux-arm64.gz"
      sha256 "630d5aa4c123db5a6c7abeab37a24cec5e2781119569a260835a68310799bf3d"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-181-1-linux-amd64.gz"
      sha256 "9c5db156699c6a4186cd84a58dae5a5336572789fc679629c52be79254e042b4"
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
