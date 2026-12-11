# frozen_string_literal: true

class Hokan < Formula
  desc "Shell-aware inline completion for real terminals"
  homepage "https://github.com/backrunner/hokan"
  version "0.1.2"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/hokan/releases/download/v0.1.2/hokan-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "bc772140d094bc048e0e0c3c816428e8c2ede77e9e34286f291a912d4ab4f113"
    end

    on_intel do
      url "https://github.com/backrunner/hokan/releases/download/v0.1.2/hokan-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "e47007a9ea37632c2cf8dd39629b6092180ac525f0f91f9857eb9e56e59f7e19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backrunner/hokan/releases/download/v0.1.2/hokan-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c32242886c2634db3ee2a81d69cdd542fdd2a7d87071b979b1b33e44bcb49a69"
    end

    on_intel do
      url "https://github.com/backrunner/hokan/releases/download/v0.1.2/hokan-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de933858c55e5ceb587d353753b16bea10a9b7513bfb9320724d72e0590c9d24"
    end
  end

  def install
    pkg_dir = Dir["hokan-*"].find { |path| File.directory?(path) }
    if pkg_dir && File.exist?("#{pkg_dir}/bin/hokan")
      bin.install "#{pkg_dir}/bin/hokan"
      man_page = "#{pkg_dir}/share/man/man1/hokan.1"
      man1.install man_page if File.exist?(man_page)
    else
      bin.install "bin/hokan"
      man1.install "share/man/man1/hokan.1" if File.exist?("share/man/man1/hokan.1")
    end
  end

  test do
    assert_match "hokan #{version}", shell_output("#{bin}/hokan --version")
  end
end
