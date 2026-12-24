# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.182.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-182-0-darwin-arm64.gz"
      sha256 "59ba3faafdfff1c09db3e12d66f7a5d15166dbb1c7112bcf70dbbc5a29113ca3"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-182-0-darwin-amd64.gz"
      sha256 "5a52c165afcc23d40d2d026eae96351e7fa3600bf6c0ed9257a472b1d4de6a6f"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-182-0-linux-arm64.gz"
      sha256 "8930a453fe532fe7c00392faa285684025e0ce1d7538ec40579d0a6ac0bbe372"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-182-0-linux-amd64.gz"
      sha256 "5654eec383f7ceb3040df29a8526a4d1eb7e283503e93448e053a9d6a71fadaa"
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
