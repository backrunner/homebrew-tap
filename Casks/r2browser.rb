cask "r2browser" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "37c98770a4f89e4b929dfaef68d59fdbc374e7b5a34b23e93e532014632e93e3",
         intel: "ccf31986c0671684c90737a483a40abcf6242dae59e9fb51ffa9cc1b3d35998b"

  url "https://github.com/backrunner/r2browser/releases/download/v#{version}/R2-Browser_#{version}_#{arch}-apple-darwin.dmg"
  name "R2 Browser"
  desc "Storage bucket browser for Cloudflare R2 and S3-compatible object storage"
  homepage "https://r2browser.pwp.sh/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on :macos

  app "R2 Browser.app"
end
