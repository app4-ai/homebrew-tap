# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.169.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-169-0-darwin-arm64.gz"
      sha256 "b855394009c774c66c3cb168f79c0cb4ad65a21816f5b4e92a05b2ad75eb3b63"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-169-0-darwin-amd64.gz"
      sha256 "69b33cd99642802f46f2ff2ea894c810698481cff88477cad765429f0e31e4e2"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-169-0-linux-arm64.gz"
      sha256 "f65ac807653e2a3b115848d355a3470f7ca779194322192261d14f64d3e1df26"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-169-0-linux-amd64.gz"
      sha256 "2a81898d65e0c3f2131d61e2618aa67919cc8525e94ac49ca71a93ee364d458e"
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
