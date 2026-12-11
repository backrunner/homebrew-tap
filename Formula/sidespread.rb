# frozen_string_literal: true

class Sidespread < Formula
  desc "Enhance audio files by reconstructing high-frequency sideband detail"
  homepage "https://github.com/backrunner/sidespread"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/sidespread/releases/download/v0.4.0/sidespread-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "d8b0dddc11037fdf66c46c893641ddc68aad59a4529df31125f55603c152e794"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/backrunner/sidespread/releases/download/v0.4.0/sidespread-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24c653db364321774389cc0457d59fcd87286f182c31efe95a22a67330f4dc66"
    end
  end

  def install
    binary = File.exist?("sidespread") ? "sidespread" : Dir["sidespread-*/sidespread"].first
    bin.install binary => "sidespread"
    models_dir = Dir.exist?("models") ? "models" : Dir["sidespread-*/models"].first
    pkgshare.install models_dir if models_dir
  end

  test do
    assert_match "sidespread #{version}", shell_output("#{bin}/sidespread --version")
  end
end
