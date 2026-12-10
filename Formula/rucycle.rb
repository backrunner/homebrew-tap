# frozen_string_literal: true

class Rucycle < Formula
  desc "Fast TUI for finding Rust projects and cleaning Cargo build artifacts"
  homepage "https://github.com/backrunner/rucycle"
  version "0.1.0-beta.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/rucycle/releases/download/v0.1.0-beta.2/rucycle-darwin-arm64.tar.gz"
      sha256 "f33d304f35daeb77cf00b914c74dcc870954ba602f4b29cdd3331dc596b796e5"
    end

    on_intel do
      url "https://github.com/backrunner/rucycle/releases/download/v0.1.0-beta.2/rucycle-darwin-x64.tar.gz"
      sha256 "279c72b1c222c54e4bf49d4735bd89d6a7e0efa8894b474689e9e7689bc80cb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backrunner/rucycle/releases/download/v0.1.0-beta.2/rucycle-linux-arm64.tar.gz"
      sha256 "b28e0331ccb86dcd3fabcb6df0d5943846cb27651cab793a51ee246a265f3993"
    end

    on_intel do
      url "https://github.com/backrunner/rucycle/releases/download/v0.1.0-beta.2/rucycle-linux-x64.tar.gz"
      sha256 "ffc50ac38534e380dadaa2788df5ff3e53ca1d623b198a83a1456f9e8db49c9d"
    end
  end

  def install
    binary = Dir["rucycle-*/rucycle"].first
    bin.install binary => "rucycle"
  end

  test do
    assert_match "rucycle #{version}", shell_output("#{bin}/rucycle --version")
  end
end
