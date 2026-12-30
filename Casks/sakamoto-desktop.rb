cask "sakamoto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.38"
  sha256 arm:   "3b88f2dfff2205522762f3fe3b658af956fc4a066b4a1c89ebd4b52d1c0f7413",
         intel: "9464d79ca6942672b9b7e7efc7b5d5e1848db233d8e3c556993f998193a7829e"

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
