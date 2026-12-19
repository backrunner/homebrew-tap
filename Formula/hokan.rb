# frozen_string_literal: true

class Hokan < Formula
  desc "Shell-aware inline completion for real terminals"
  homepage "https://github.com/backrunner/hokan"
  version "0.1.3"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/backrunner/hokan/releases/download/v0.1.3/hokan-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "418614fc5ba1ac8df9d6594551199c9a2f1e6870cb7fd47b679c3ed1d3bd4c0f"
    end

    on_intel do
      url "https://github.com/backrunner/hokan/releases/download/v0.1.3/hokan-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "b85229d06da9264faa88c6079ee44f329a5e1c8bfe5883cf204d79aa9be56f99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backrunner/hokan/releases/download/v0.1.3/hokan-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "26935793969cbf3917240e9468b3824f16726a8065da461f1ed0aa8340fba8e6"
    end

    on_intel do
      url "https://github.com/backrunner/hokan/releases/download/v0.1.3/hokan-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "462b804cfa0bd44d364908dd79678d700b16038da4f25f8916c78fcbe8e5558d"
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
