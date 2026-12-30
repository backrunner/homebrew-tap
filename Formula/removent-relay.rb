# frozen_string_literal: true

class RemoventRelay < Formula
  desc "Self-hosted relay server for Removent remote desktop"
  homepage "https://github.com/backrunner/removent"
  version "0.2.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.6/removent-relay-v0.2.6-macos-universal.tar.gz"
      sha256 "24d4354f25020aac7857a8afb3a7054b16229596c33f91dae852e95374ab7a17"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.6/removent-relay-v0.2.6-macos-universal.tar.gz"
      sha256 "24d4354f25020aac7857a8afb3a7054b16229596c33f91dae852e95374ab7a17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.6/removent-relay-v0.2.6-linux-aarch64.tar.gz"
      sha256 "ded8953d9217cc61c9e07b78f9eb71e89575baf60c86d7dea202b8d635985f1a"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.6/removent-relay-v0.2.6-linux-x86_64.tar.gz"
      sha256 "8e3ebeb1b645c8d5a75bb61695beeb2ff0bbd44c7b8515446d0c53cc6a63780c"
    end
  end

  def install
    bin.install "removent-relay"
  end

  test do
    assert_match "removent-relay #{version}", shell_output("#{bin}/removent-relay --version")
  end
end
