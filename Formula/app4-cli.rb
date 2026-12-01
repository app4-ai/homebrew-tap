# typed: false
# frozen_string_literal: true

# Rendered from cli/manifest.json by `go run ./tools/homebrew render` in the
# app4-cli release pipeline. Do not edit by hand: every release opens a pull
# request that replaces this file.
class App4Cli < Formula
  desc "Command-line interface for the App4 platform"
  homepage "https://app4.dev"
  version "1.154.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-154-0-darwin-arm64.gz"
      sha256 "ba8aab82d40fbf376703e3833bcfce93cbc2469cd0a269a5b35c9b2b947a18be"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-154-0-darwin-amd64.gz"
      sha256 "642ce6ace6aeb057745a39e476771db38c9febdcd10d37db9db54d3adc36a4ba"
    end
  end

  on_linux do
    on_arm do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-154-0-linux-arm64.gz"
      sha256 "ce868c250030c031df91bb837b45fa1f9db045d0e5fc01e525f1b7f25f8d16f7"
    end
    on_intel do
      url "https://s3.app4.studio/app4-studio/cli/app4-v1-154-0-linux-amd64.gz"
      sha256 "dffb6f954e65759d9027a046adbd641912bb5473ca39c07b8d8a35eeb5488df1"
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
