cask "postgate" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "33c18d7e6df371bfeddd358bee471e64f411749df1e10706b3f84883e45ce4b7",
         intel: "7a2c079b8199dfcc88202cdd06527b80738c83f724086c202b1434d9d3457120"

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
