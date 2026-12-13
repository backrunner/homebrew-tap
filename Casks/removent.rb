cask "removent" do
  version "0.2.1"
  sha256 "beaadd9e26a4bc136fcf577774534103328d1b7b50a134ccc0a47a651511f0ba"

  url "https://github.com/backrunner/removent/releases/download/v0.2.1/Removent-#{version}-macos-arm64.dmg"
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
