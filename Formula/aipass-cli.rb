# frozen_string_literal: true

class AipassCli < Formula
  desc "Local-first encrypted AI provider credential manager CLI"
  homepage "https://github.com/backrunner/aipass"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/aipass/releases/download/v0.2.1/aipass-cli-macos.tar.gz"
      sha256 "f680854993e61d94c9ddf6cce25e456e58b5de859e240b9b25934c1ab93878c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/backrunner/aipass/releases/download/v0.2.1/aipass-cli-linux.tar.gz"
      sha256 "215cc362e84789375e774add69ff6fa74c7ff7b24783482f87d864f730c7bd9c"
    end
  end

  def install
    bin.install "aipass", "aipass-agent", "aipass-native-host"
  end

  test do
    assert_match "aipass #{version}", shell_output("#{bin}/aipass --version")
  end
end
