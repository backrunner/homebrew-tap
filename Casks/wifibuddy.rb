cask "wifibuddy" do
  version "0.2.0"
  sha256 "c69ae59ae0cbbde7d5c349e675006b1a12427c30eb1e0b798652da441caf0cdc"

  url "https://github.com/backrunner/WiFiBuddy/releases/download/v#{version}/WiFiBuddy-#{version}.dmg"
  name "WiFiBuddy"
  desc "Modern Wi-Fi channel analyzer built with Swift"
  homepage "https://github.com/backrunner/WiFiBuddy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "WiFiBuddy.app"
end
