# frozen_string_literal: true

class RemoventRelay < Formula
  desc "Self-hosted relay server for Removent remote desktop"
  homepage "https://github.com/backrunner/removent"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.3/removent-relay-v0.2.3-macos-universal.tar.gz"
      sha256 "ee8fc5f9d1bc5f70b583adb36ddaf39c4e6659c0821eb7a3e2057d9ac46735db"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.3/removent-relay-v0.2.3-macos-universal.tar.gz"
      sha256 "ee8fc5f9d1bc5f70b583adb36ddaf39c4e6659c0821eb7a3e2057d9ac46735db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.3/removent-relay-v0.2.3-linux-aarch64.tar.gz"
      sha256 "3727bced85765221605769acd6bd9f5f0c2b1cfed8f5a2d5f5de09251bb28fdd"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.3/removent-relay-v0.2.3-linux-x86_64.tar.gz"
      sha256 "f13f5dac1f233a449bebdbc58a0f49e7aa8240f3432d55518db1aac0ebbafaad"
    end
  end

  def install
    bin.install "removent-relay"
  end

  test do
    assert_match "removent-relay #{version}", shell_output("#{bin}/removent-relay --version")
  end
end
