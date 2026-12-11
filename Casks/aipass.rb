cask "aipass" do
  version "0.2.1"
  sha256 "ecdfbbaa4ccd1bfc3eb6da774d6aa3daae4be7d2a1e20be882e7964528c2b81d"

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
