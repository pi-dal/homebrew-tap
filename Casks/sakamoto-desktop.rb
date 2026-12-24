cask "sakamoto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.37"
  sha256 arm:   "24bf680b245b6bf4324dbf126bd400f35e82a88593d716932a4e322a0c186e0f",
         intel: "74830b47c90c71b11824cde187fa8c6d9cbd6730630cb309c1c4d07838e47bc4"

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
