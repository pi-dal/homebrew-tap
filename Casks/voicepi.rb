cask "voicepi" do
  version "1.13.0"
  sha256 "f81395a40ca70f8800270b58e40330eab7f6bf9eabbfb8ec19834f9707d730f4"

  url "https://github.com/pi-dal/VoicePi/releases/download/v#{version}/VoicePi-#{version}.zip"
  name "VoicePi"
  desc "Menu-bar voice input app built with SwiftPM"
  homepage "https://github.com/pi-dal/VoicePi"

  depends_on macos: :sonoma

  app "VoicePi.app"
end
