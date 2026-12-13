# frozen_string_literal: true

class RemoventRelay < Formula
  desc "Self-hosted relay server for Removent remote desktop"
  homepage "https://github.com/backrunner/removent"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.1/removent-relay-v0.2.1-macos-universal.tar.gz"
      sha256 "a7d6fb3589d5ec54454c5a45423a95a83684a66d614d531328263e22a37af7ea"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.1/removent-relay-v0.2.1-macos-universal.tar.gz"
      sha256 "a7d6fb3589d5ec54454c5a45423a95a83684a66d614d531328263e22a37af7ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.1/removent-relay-v0.2.1-linux-aarch64.tar.gz"
      sha256 "e71393b2ca0bea238bf7323695b18433fa438793672b846ada966012f52bc200"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.1/removent-relay-v0.2.1-linux-x86_64.tar.gz"
      sha256 "6655322321f4546b19dfebebcd54041701acf2d930e403d9222de5e65ddb4b8b"
    end
  end

  def install
    bin.install "removent-relay"
  end

  test do
    assert_match "removent-relay #{version}", shell_output("#{bin}/removent-relay --version")
  end
end
