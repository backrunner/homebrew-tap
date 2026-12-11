cask "wvst" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0-alpha.3"
  sha256 arm:   "b4364762e9d051c4adb91f30faf15f4f202dcdcb5174fc731d034c70bc6597c2",
         intel: "60cdb6c9cd3146131b0b2501123e6831b169355fe63b603660a14522b52a58b8"

  url "https://github.com/backrunner/wvst/releases/download/v#{version}/wvst-#{version}-#{arch}-apple-darwin.dmg"
  name "WVST"
  desc "VST plugin bridge runtime for web audio workflows"
  homepage "https://github.com/backrunner/wvst"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[0-9A-Za-z.-]+)?)$/i)
    strategy :github_releases
  end

  binary "wvst-#{version}-#{arch}-apple-darwin/bin/wvst-bridge-server"
  binary "wvst-#{version}-#{arch}-apple-darwin/bin/wvst-host-worker"
end
