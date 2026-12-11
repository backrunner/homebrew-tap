# frozen_string_literal: true

class CodexMigrator < Formula
  desc "Migrate Codex conversation history between providers and project directories"
  homepage "https://github.com/backrunner/codex-migrator"
  url "https://registry.npmjs.org/codex-migrator/-/codex-migrator-0.1.0.tgz"
  sha256 "c4c6c06d6ee3630ca552d2dba7d71bb920e459ba4d6290948d92549a9cd7bf6d"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codex-migrate --version")
  end
end
