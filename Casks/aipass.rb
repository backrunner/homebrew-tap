cask "aipass" do
  version "0.2.2"
  sha256 "74e7a25a75c776efe14dd1d66844526f6d438a784d7565203c9580f4d2f29a7b"

  url "https://github.com/backrunner/aipass/releases/download/v#{version}/AIPass-macOS-#{version}.dmg"
  name "AIPass"
  desc "Local-first encrypted credential manager for AI providers"
  homepage "https://github.com/backrunner/aipass"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "AIPass.app"
end
