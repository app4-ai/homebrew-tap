# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.158.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-1-darwin-arm64.gz"
      sha256 "acc19edc3913b342403f21b84927cb7d76e974143e8865af7255ee33d84fc159"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-1-darwin-amd64.gz"
      sha256 "a256cf200d3b6825f814eb5b0dd20a0e74ec95ef3ffa670e75c82752124248f3"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-1-linux-arm64.gz"
      sha256 "dcaae3c627822bdce1be4a7c5562acb521a6bf0fa928473e39012c742bed414a"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-158-1-linux-amd64.gz"
      sha256 "73a557bd04fdf68f6f36ffb767f6590ab177a9d4cbbdd73a705cdacf7d04005b"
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
