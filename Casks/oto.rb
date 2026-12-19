cask "oto" do
  version "1.0.2"
  sha256 "d34fbb13bfaa65fcf67fb7689fb4249d622bf1d58135dd1308503458a050bfb2"

  url "https://github.com/pi-dal/homebrew-tap/releases/download/oto-v#{version}/Oto-#{version}-darwin-arm64.zip"
  name "Oto"
  desc "Menu-bar Apple Music vocal capture and practice-pack companion"
  homepage "https://github.com/pi-dal/homebrew-tap#oto"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Oto.app"

  zap trash: [
    "~/Library/Application Support/Oto",
    "~/Library/Preferences/com.pidal.oto.mac.plist",
  ]

  caveats <<~EOS
    Oto requires macOS 14.2 (Sonoma) or later on Apple Silicon (Core Audio Process Taps).
    Ensure `uv` (via mise or Homebrew) and `ffmpeg` are on PATH for local `.otopack` generation.
  EOS
end
