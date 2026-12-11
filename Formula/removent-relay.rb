# frozen_string_literal: true

class RemoventRelay < Formula
  desc "Self-hosted relay server for Removent remote desktop"
  homepage "https://github.com/backrunner/removent"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.0/removent-relay-v0.2.0-macos-universal.tar.gz"
      sha256 "e27cfb1d76a9f67f2b19b61d287e82610d5724e8dd1b2e5ce466c60c1cb0e4ae"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.0/removent-relay-v0.2.0-macos-universal.tar.gz"
      sha256 "e27cfb1d76a9f67f2b19b61d287e82610d5724e8dd1b2e5ce466c60c1cb0e4ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.0/removent-relay-v0.2.0-linux-aarch64.tar.gz"
      sha256 "06139894fbd8ebb26800f21c4c466149c6421114d382e6732213813da6cab074"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.0/removent-relay-v0.2.0-linux-x86_64.tar.gz"
      sha256 "e496a4fd9195260b6488554c7e91f225a4b0a8a3bf0c8e97aaa925b5a28c76ee"
    end
  end

  def install
    bin.install "removent-relay"
  end

  test do
    assert_match "removent-relay #{version}", shell_output("#{bin}/removent-relay --version")
  end
end
