cask "sakamoto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.35"
  sha256 arm:   "f160ab7973aa0d35d02d8caac6d014ae50aba1254eaee1e6a0c72a74bc0c4cc5",
         intel: "04d759e7a7246b8d6f784d76889722f6dc84fb7d735f065c7bb23c4c25c84de4"

  url "https://github.com/pi-dal/sakamoto/releases/download/desktop-v#{version}/sakamoto-menubar-v#{version}-darwin-#{arch}.zip"
  name "Sakamoto"
  desc "Menu bar connection client with node and routing controls"
  homepage "https://github.com/pi-dal/sakamoto"

  livecheck do
    url :url
    regex(/^desktop-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :monterey

  app "Sakamoto.app"

  caveats <<~EOS
    Open Sakamoto from Applications. Configuration and background services
    are set up separately using the bundled TUI or the sakamoto CLI formula.
    Installation does not start a tunnel or install privileged services.
  EOS
end
