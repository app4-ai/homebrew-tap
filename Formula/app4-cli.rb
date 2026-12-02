# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.155.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-2-darwin-arm64.gz"
      sha256 "a738513fcffa4a59d61dabd7177c430ffeb4437a8ed028761a67845d1473bdb9"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-2-darwin-amd64.gz"
      sha256 "5a4535f7bd25639708b45ab284467a858206f1c5a77f3d25390e8fb8c71cc40f"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-2-linux-arm64.gz"
      sha256 "0f31a0de7012b6bcab3165970f2fc51efa64685e015c53fca77dcd6eb6f5c75c"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-155-2-linux-amd64.gz"
      sha256 "05e36dda543b0ea8f7afdfa41493c3a638eb7dc6635b08abcd9baa8f3f774354"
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
