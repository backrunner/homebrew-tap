# frozen_string_literal: true

class StartClaude < Formula
  desc "Manage and start Claude Code with profiles, load balancing, and transformers"
  homepage "https://github.com/backrunner/start-claude"
  url "https://registry.npmjs.org/start-claude/-/start-claude-0.10.1.tgz"
  sha256 "a52ccc21862178613c82a0bc4acf97a0ec6d0de2fd8f2794601f91e2d0f7cf1e"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/start-claude --version")
  end
end
