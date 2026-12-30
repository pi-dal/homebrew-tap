cask "sakamoto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.39"
  sha256 arm:   "13d27dd30865e6ea51c66eaefa057c09a82ab818aa035a33e1846b824af529ce",
         intel: "cd351fb965a127509a0769177704128dea9d1b6c90c8d6809ec6ef9c875abd53"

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
