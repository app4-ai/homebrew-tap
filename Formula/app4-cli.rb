# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.163.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-163-0-darwin-arm64.gz"
      sha256 "c5e4bdf9bed4f09c33f41e2f7f735087fe30912c1129da48bb4fb7bacabdb8c7"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-163-0-darwin-amd64.gz"
      sha256 "c8c89b4ebd08e57fa7570c01160d58e240661c44301db39a6a8e7403e9ed6746"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-163-0-linux-arm64.gz"
      sha256 "dd7d03caaa4185fdfbf492529352505caaeec0f1291f84d1c4985030c9f708ae"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-163-0-linux-amd64.gz"
      sha256 "1ceecaf352be19960d7fc6a9b10b92c7bcba19bb781009b5e125520c658b7af9"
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
