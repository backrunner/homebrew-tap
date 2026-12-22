# frozen_string_literal: true

class Svedocs < Formula
  desc "CLI for the svedocs SvelteKit documentation framework"
  homepage "https://github.com/backrunner/svedocs"
  url "https://registry.npmjs.org/svedocs-cli/-/svedocs-cli-0.6.0.tgz"
  sha256 "25ccbf1a707524125ffbe26e0edc6ebda768ae507d9793986c9ccaa13c68706d"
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
