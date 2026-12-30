cask "removent" do
  version "0.2.6"
  sha256 "42b9f5381c0f24e8f5203bcd031fb3d5c1a8cdf0d8966f62ce99709829f3177d"

  url "https://github.com/backrunner/removent/releases/download/v0.2.6/Removent-#{version}-macos-arm64.dmg"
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
