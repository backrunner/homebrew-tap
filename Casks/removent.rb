cask "removent" do
  version "0.2.10"
  sha256 "af53ed7b140be2b9a77045aecc797ca2bbb199c539e928dd866ea0471bafccec"

  url "https://github.com/backrunner/removent/releases/download/desktop-v0.2.10/Removent-#{version}-macos-arm64.dmg"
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
