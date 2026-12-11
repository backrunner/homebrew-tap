# frozen_string_literal: true

class ProjectMigrator < Formula
  desc "Migrate project directories to a new location while keeping symlinks"
  homepage "https://github.com/backrunner/project-migrator"
  url "https://registry.npmjs.org/@backrunner/project-migrator/-/project-migrator-0.1.0.tgz"
  sha256 "1aa2a5340d3e85739189700dc1f0a112040b055f009c98138d9310af55e17041"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/project-migrate --version")
  end
end
