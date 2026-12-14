# frozen_string_literal: true

class StartClaude < Formula
  desc "Manage and start Claude Code with profiles, load balancing, and transformers"
  homepage "https://github.com/backrunner/start-claude"
  url "https://registry.npmjs.org/start-claude/-/start-claude-0.10.2.tgz"
  sha256 "bc96b5ea81dd253dfa3e75e6a533bf0e53e4e931e07b0b7be54851eaf4aca3e4"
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
