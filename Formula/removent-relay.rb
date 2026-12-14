# frozen_string_literal: true

class RemoventRelay < Formula
  desc "Self-hosted relay server for Removent remote desktop"
  homepage "https://github.com/backrunner/removent"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.2/removent-relay-v0.2.2-macos-universal.tar.gz"
      sha256 "db504984f2a814cfb14c31e1a730d09572557ac8f05248a67f2a922f038d1d22"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.2/removent-relay-v0.2.2-macos-universal.tar.gz"
      sha256 "db504984f2a814cfb14c31e1a730d09572557ac8f05248a67f2a922f038d1d22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backrunner/removent/releases/download/v0.2.2/removent-relay-v0.2.2-linux-aarch64.tar.gz"
      sha256 "f5b98020a83223da372631d0fef33eb6c98a43d1b817bf5a2dd4c6a847ef690c"
    end

    on_intel do
      url "https://github.com/backrunner/removent/releases/download/v0.2.2/removent-relay-v0.2.2-linux-x86_64.tar.gz"
      sha256 "10eda249af0c504185ffd2d4b85a835a87fc194d2aa05cd3d5f25cd90536bed9"
    end
  end

  def install
    bin.install "removent-relay"
  end

  test do
    assert_match "removent-relay #{version}", shell_output("#{bin}/removent-relay --version")
  end
end
