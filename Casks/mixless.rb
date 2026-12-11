cask "mixless" do
  version "0.1.0"
  sha256 "fcd373ba9aab74a9777ccd061ab5f828842de01aa3cb4adea0b5bfe11201e0e4"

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
