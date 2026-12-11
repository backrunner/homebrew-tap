# frozen_string_literal: true

class Svedocs < Formula
  desc "CLI for the svedocs SvelteKit documentation framework"
  homepage "https://github.com/backrunner/svedocs"
  url "https://registry.npmjs.org/svedocs-cli/-/svedocs-cli-0.5.0.tgz"
  sha256 "3a7162ba46d57645593ab3dafd1adb02ac1c56f30f9b808649c3a25525a0a43d"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "Create a new svedocs project", shell_output("#{bin}/svedocs --help")
  end
end
