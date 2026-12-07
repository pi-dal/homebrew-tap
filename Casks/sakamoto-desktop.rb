cask "sakamoto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.33"
  sha256 arm:   "b940885e60ab84121d2f4df507c3e5a442ab34a2bae488b769294fbe80d18f5b",
         intel: "66587bd793fbbcc39f6684a75b538b80da3c0de48648bf1b14a03a5116aee3f0"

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
