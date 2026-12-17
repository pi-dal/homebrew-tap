cask "herdr-agent" do
  version "0.1.1"
  sha256 "7ab1a684641a2702c2985b8e0c008cc2d6bfae7c91c9ae77c2e41fd4d77dc547"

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
