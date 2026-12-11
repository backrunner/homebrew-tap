# frozen_string_literal: true

class Killport < Formula
  desc "Kill processes listening on a port with an interactive TUI"
  homepage "https://github.com/backrunner/killport-cli"
  url "https://registry.npmjs.org/@backrunner/killport/-/killport-0.1.0.tgz"
  sha256 "bbbd61388b91c647c9a3275a35c06c4b700209345c88536f158785162e5dc88f"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/killport --version")
  end
end
