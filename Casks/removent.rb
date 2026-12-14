cask "removent" do
  version "0.2.2"
  sha256 "a33f6f2aec2c61b8e4e3da25500945aae7224bfae6dba193113123ffd81d5166"

  url "https://github.com/backrunner/removent/releases/download/v0.2.2/Removent-#{version}-macos-arm64.dmg"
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
