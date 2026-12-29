cask "herdr-agent" do
  version "1.2.0"
  sha256 "343c9bf6d0d10d9d23772f6f461dd8edf3116269953b32eb1a3a9d218c8e56b6"

  url "https://github.com/pi-dal/homebrew-tap/releases/download/herdr-agent-v#{version}/HerdrAgent-#{version}-darwin-arm64.zip"
  name "HerdrAgent"
  desc "Native SwiftUI PA coordinator for Herdr, Herdr Core, and Magpie"
  homepage "https://github.com/pi-dal/homebrew-tap#herdragent"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "HerdrAgent.app"

  zap trash: [
    "~/Library/Application Support/HerdrAgent",
    "~/Library/Preferences/com.pidal.herdragent.plist",
  ]
end
