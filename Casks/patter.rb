cask "patter" do
  version "0.1.0"
  sha256 "a39fc54e2208d313e76af6338f15a8166775bcca541b36a87470ff9bf95a764e"

  url "https://github.com/backrunner/patter/releases/download/v#{version}/Patter-#{version}-arm64.dmg"
  name "Patter"
  desc "Live bilingual captions and local translation for text, screens and webpages"
  homepage "https://github.com/backrunner/patter"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Patter.app"
end
