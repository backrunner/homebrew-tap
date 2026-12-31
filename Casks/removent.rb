cask "removent" do
  version "0.2.8"
  sha256 "f6ac541586d5457a627ea851eabd99d85e2b95e40e21630234ae3323af627339"

  url "https://github.com/backrunner/removent/releases/download/desktop-v0.2.8/Removent-#{version}-macos-arm64.dmg"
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
