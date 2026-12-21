cask "sakamoto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.36"
  sha256 arm:   "0dff100c91b6f33a8b5bfcf333f37d92f4cf8f5dfd52dce4a3c12ac6a668c852",
         intel: "0f5be037344f8df104aef295dcbf73a99fe407aa7235edb214efbecbb9c9ae9c"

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
