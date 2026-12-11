cask "postgate" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0-beta.4"
  sha256 arm:   "f2fb07d53dc420caab3c50bb7ad5e7cc4169fd37bd0f3572b0ec92c2caf78536",
         intel: "f852988e97df0b5a45f8b26801d2ed59c8273e7bbdb7ec49cfbfb1b7f4a49327"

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
