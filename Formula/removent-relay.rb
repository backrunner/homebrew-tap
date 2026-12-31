# frozen_string_literal: true

class RemoventRelay < Formula
  desc "Self-hosted relay server for Removent remote desktop"
  homepage "https://github.com/backrunner/removent"
  version "0.2.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.9/removent-relay-v0.2.9-macos-universal.tar.gz"
      sha256 "cede6dd7cd34816314212bfa986857b739dd6cd4b81f4f81ce28b734ea5241ad"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.9/removent-relay-v0.2.9-macos-universal.tar.gz"
      sha256 "cede6dd7cd34816314212bfa986857b739dd6cd4b81f4f81ce28b734ea5241ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.9/removent-relay-v0.2.9-linux-aarch64.tar.gz"
      sha256 "ec72f531125a7fc0632f83ae51ebbc3a9839aacff04faaa11007f6dcf18018c3"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.9/removent-relay-v0.2.9-linux-x86_64.tar.gz"
      sha256 "7e6e8c0057fde3e6d1e5697bd354f8c361baae65ea31139e97909dc92d9a055e"
    end
  end

  def install
    bin.install "removent-relay"
  end

  test do
    assert_match "removent-relay #{version}", shell_output("#{bin}/removent-relay --version")
  end
end
