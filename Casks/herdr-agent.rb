cask "herdr-agent" do
  version "0.1.0"
  sha256 "94c7c0f249d7b9848d5a899d79e8bc0781f9858cf9dcc6632839867b9049d6b2"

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
