cask "postgate" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "239ddfd98fdb8678f0478346d721f21a7d6b8fc5a3f73286527ba70b2033158d",
         intel: "96f5a1295aa62b6c5efc4b14f40f57531aebcc92d60d296de89870185b9c5cc8"

  url "https://github.com/backrunner/postgate/releases/download/v#{version}/PostGate_#{version}_#{arch}.dmg"
  name "PostGate"
  desc "Desktop MITM proxy for local frontend development and request debugging"
  homepage "https://github.com/backrunner/postgate"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[0-9A-Za-z.-]+)?)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on :macos

  app "PostGate.app"
end
