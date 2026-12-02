# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.155.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-3-darwin-arm64.gz"
      sha256 "5d8220e6e7797338a566479949eacf74f794c83491adc9bb110a85a7e6c91720"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-3-darwin-amd64.gz"
      sha256 "7c8f08ec247c921d6923f93b9974db47329c099753ad17794287f5853cb57e1d"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-3-linux-arm64.gz"
      sha256 "679b9c2a3083ec306afce1119155239fa7d90a049541fbbeb0d759e8625dfece"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-3-linux-amd64.gz"
      sha256 "06dc78f03d3b8dcec1a6ce07adedf8f3078107ec9daf12da6620e77e42217f7c"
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
