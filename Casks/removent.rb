cask "removent" do
  version "0.2.3"
  sha256 "21f9e2d59175f79e86b994125345f345ceeab94597fb4a06d16a32cd42b085fb"

  url "https://github.com/backrunner/removent/releases/download/v0.2.3/Removent-#{version}-macos-arm64.dmg"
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
