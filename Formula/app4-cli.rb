# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.172.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-172-0-darwin-arm64.gz"
      sha256 "2128d06c1f1ce8945bea55b9a93f3aa23cf7dd46d38b6c9cf41178f17d07c1b1"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-172-0-darwin-amd64.gz"
      sha256 "6ad41af2cf0f5bc1c2481e7943e3ae82b49758b3684006f4bc0838c9e209ffcc"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-172-0-linux-arm64.gz"
      sha256 "1e48adff037250633297c9c30448f6a2281173ddd84c5a7337d5f679015b44a8"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-172-0-linux-amd64.gz"
      sha256 "0fcfe2cd2f1f21321c05dc723ecde9d25c8534e4f419b00403d68b3500017b8d"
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
