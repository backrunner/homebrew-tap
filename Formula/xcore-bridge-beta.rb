class XcoreBridgeBeta < Formula
  desc "Wrap xray-core VLESS nodes as Surge External Proxy programs"
  homepage "https://github.com/backrunner/xcore-bridge"

  if OS.mac? && (Hardware::CPU.arm? || Hardware::CPU.in_rosetta2?)
    url "https://github.com/backrunner/xcore-bridge/releases/download/v0.1.0-beta.17/xcore-bridge_v0.1.0-beta.17_darwin_arm64.tar.gz"
    sha256 "70143107913522fe199d6680010081b7f7c1aa5cb34c09b1026b94093bc3f189"
  else
    url "https://github.com/backrunner/xcore-bridge/releases/download/v0.1.0-beta.17/xcore-bridge_v0.1.0-beta.17_darwin_amd64.tar.gz"
    sha256 "901470cb4db097aa7c554e84af849c21638ed073db7dddcd60c05e07e59a3a51"
  end

  license "MIT"

  depends_on :macos

  def install
    binary = Dir["xcore-bridge_*/xcore-bridge"].first
    bin.install binary => "xcore-bridge"
  end

  def caveats
    <<~EOS
      Homebrew manages upgrades for this installation:
        brew upgrade backrunner/tap/xcore-bridge-beta
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xcore-bridge version")
  end
end
