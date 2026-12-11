# frozen_string_literal: true

class Maskman < Formula
  desc "HTTP/3 MASQUE CONNECT-IP and CONNECT-UDP proxy in Rust"
  homepage "https://github.com/backrunner/maskman"
  version "0.1.0-rc.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/maskman/releases/download/v0.1.0-rc.2/maskman-0.1.0-rc.2-aarch64-apple-darwin.tar.gz"
      sha256 "92c93f56ea56fa782f38da8b5d3a2289906d52af1623f38439ffa67120e84569"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backrunner/maskman/releases/download/v0.1.0-rc.2/maskman-0.1.0-rc.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d2d47e80b75048084154f31fd1236c0a7efc9cac9da6bfd1359f95edccfc494f"
    end

    on_intel do
      url "https://github.com/backrunner/maskman/releases/download/v0.1.0-rc.2/maskman-0.1.0-rc.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "104b5b9674002b8967ee601fbbcd97db35c17a24e62c888f5dbf1fdfd0caa75f"
    end
  end

  def install
    bin.install "maskman"
  end

  test do
    base_version = version.to_s.sub(/-.*/, "")
    assert_match "maskman #{base_version}", shell_output("#{bin}/maskman --version")
  end
end
