# frozen_string_literal: true

class AipassCli < Formula
  desc "Local-first encrypted AI provider credential manager CLI"
  homepage "https://github.com/backrunner/aipass"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/aipass/releases/download/v0.2.2/aipass-cli-macos.tar.gz"
      sha256 "b3f2603b30cf3db025473ba4d7905daaad07ac77809a0607e37877f6f271ab68"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/backrunner/aipass/releases/download/v0.2.2/aipass-cli-linux.tar.gz"
      sha256 "8c62a3d19df66920551737c9d18377266051628568ec0d06531822305e6ec326"
    end
  end

  def install
    bin.install "aipass", "aipass-agent", "aipass-native-host"
  end

  test do
    assert_match "aipass #{version}", shell_output("#{bin}/aipass --version")
  end
end
