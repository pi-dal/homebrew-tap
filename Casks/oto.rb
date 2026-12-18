cask "oto" do
  version "1.0.1"
  sha256 "d148c8c250c7788f1797fe8798bf27962dfe4cba617ff2bfbfcb7de4ad3d74bb"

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
