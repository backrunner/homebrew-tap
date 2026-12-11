cask "r2browser" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1-beta.4"
  sha256 arm:   "4f95cc08297fae6b4cdcfab1b4f745e0ac2cc9b42c33a990a39d8405bdbb6b3a",
         intel: "d77bd05c447694d8f1a9a195b0cfd1837fabfba5fa01e32aede22e6da67910e0"

  url "https://github.com/backrunner/r2browser/releases/download/v#{version}/R2-Browser_#{version}_#{arch}-apple-darwin.dmg"
  name "R2 Browser"
  desc "Storage bucket browser for Cloudflare R2 and S3-compatible object storage"
  homepage "https://github.com/backrunner/r2browser"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[0-9A-Za-z.-]+)?)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on :macos

  app "R2 Browser.app"
end
