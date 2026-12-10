class Procwatch < Formula
  desc "Rust-first process manager for JavaScript and TypeScript Node.js apps"
  homepage "https://github.com/backrunner/procwatch"
  url "https://github.com/backrunner/procwatch/archive/refs/tags/v0.1.0-beta.1.tar.gz"
  sha256 "ed2fbf250c4868ad116046cf48ac943be734c266991ab6c1a79955c5756b9044"
  license "MIT"

  depends_on "rust" => :build
  depends_on "node"

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/procwatch-cli")

    (lib/"procwatch/node-support").install "packages/node-support/dist/config-loader.js"
    (lib/"procwatch/node-support").install "packages/node-support/dist/package-json.js"
    (lib/"procwatch/node-support").install "packages/node-support/dist/protocol.js"
    (lib/"procwatch/cluster-shim").install "packages/cluster-shim/dist/index.js"

    libexec.install bin/"procwatch"
    (bin/"procwatch").write_env_script libexec/"procwatch", {
      "PROCWATCH_NODE_SUPPORT_LOADER" => (lib/"procwatch/node-support/config-loader.js").to_s,
      "PROCWATCH_CLUSTER_SHIM"        => (lib/"procwatch/cluster-shim/index.js").to_s,
    }
  end

  test do
    assert_match "procwatch #{version}", shell_output("#{bin}/procwatch --version")
  end
end
