cask "herdr-agent" do
  version "1.3.0"
  sha256 "2ae5eef702d45f6b26590a7bb160a75d7ea2879d5a1309bfcf73887bc924899b"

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
