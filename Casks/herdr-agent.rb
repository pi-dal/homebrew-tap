cask "herdr-agent" do
  version "1.2.2"
  sha256 "66404a4aaa01ab59710e570c5fc04aafeb0373c857954511ae24ad49059926e0"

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
