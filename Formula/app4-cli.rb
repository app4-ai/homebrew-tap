# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.155.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-4-darwin-arm64.gz"
      sha256 "44e7e69bc002ab9860fe937ac575e66575f0363e83413b1aac154afe030c9e12"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-4-darwin-amd64.gz"
      sha256 "28e82482b4491b69c707cc2dcd2dfd9fc03b7cf38e0c4be11ade3e630952f32a"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-4-linux-arm64.gz"
      sha256 "82618aeed060987b38b4e728bef45a6382bafc629c4e05526415df7332b1ad65"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-4-linux-amd64.gz"
      sha256 "f3489c3b854e8c3282aae6bac454b034432cafe4db6c137bd785aaa5a51ed5c8"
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
