# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.188.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-188-0-darwin-arm64.gz"
      sha256 "6f3437bd501157397e59361b5690dd3ff289ec2f013e2dca4e2e43feab97ae1c"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-188-0-darwin-amd64.gz"
      sha256 "bfc20530f6ee687e201bd1648ae927898f40b953a7d9cd2ce898e146f9f7aff6"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-188-0-linux-arm64.gz"
      sha256 "961b53e08bcc1fdd2fc7bcc2342519e26142ed012f006a7c2c7002ba7970805e"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-188-0-linux-amd64.gz"
      sha256 "ffa458ecffc9e48e71b9b84cc31baf8efe19c26f79da4eb27fb84d584e1cc41f"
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
