cask "removent" do
  version "0.2.0"
  sha256 "924b35b9a68552329910b0d07d5b24e2dc8b1a451b0ef24301c34188b9072c3e"

  url "https://github.com/backrunner/removent/releases/download/v#{version}/Removent-#{version}-macos-arm64.dmg"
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
