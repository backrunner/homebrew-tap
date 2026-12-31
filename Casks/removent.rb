cask "removent" do
  version "0.2.9"
  sha256 "3018535f0ed6b38765ac4046292eae590e3e137df2124f7786597b47106531a0"

  url "https://github.com/backrunner/removent/releases/download/v0.2.9/Removent-#{version}-macos-arm64.dmg"
  name "Removent"
  desc "Remote desktop host with mobile controllers over LAN or self-hosted relay"
  homepage "https://github.com/backrunner/removent"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Removent.app"
end
