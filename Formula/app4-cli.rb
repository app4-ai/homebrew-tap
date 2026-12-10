# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.167.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-167-0-darwin-arm64.gz"
      sha256 "4d4aad3bb63ccd76bd28909b3d574e7928c525621adb724476abf11b5b920ed1"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-167-0-darwin-amd64.gz"
      sha256 "a358ba3dda3bea5814a3642d973d4cadbbcf2a274e7a1f452d596a8942c301ae"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-167-0-linux-arm64.gz"
      sha256 "456bb4f4de48029153f00666a36dbf44c9f55230b216e57a3e0717714429f89e"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-167-0-linux-amd64.gz"
      sha256 "7542db144bb8a278db67302188b5d742df8b61ac5a78bb111ee268607bbbc5ed"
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
