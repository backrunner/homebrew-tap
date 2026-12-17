cask "mixless" do
  version "0.2.0"
  sha256 "8842e198217db2c0e5cd19963fcf36d89145b035bd4b1f3eaec8fa9aaea115ea"

  url "https://github.com/backrunner/mixless/releases/download/v#{version}/Mixless-macOS-#{version}.dmg"
  name "Mixless"
  desc "Native DJ workspace with dual decks, AutoMix, and local AI stems"
  homepage "https://github.com/backrunner/mixless"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Mixless.app"
end
