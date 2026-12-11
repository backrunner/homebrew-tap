cask "localstack" do
  version "0.2.3"
  sha256 "21a8740b3e3cb36281807850a1cdc1b81c0768f364ce63e8c00e23a82dfac8e1"

  url "https://github.com/backrunner/localstack/releases/download/v#{version}/LocalStack-#{version}.dmg"
  name "LocalStack"
  desc "Focused control surface for local web development"
  homepage "https://github.com/backrunner/localstack"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "LocalStack.app"
end
