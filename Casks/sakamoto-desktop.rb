cask "sakamoto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.34"
  sha256 arm:   "5213a54f68b200c6613037fd7c8ac9c797175a405527d0f6c0197b23c1954776",
         intel: "85ac44ed6c4983ee5d85487a7c3600da7d035c25f142ab038cde4f431f4704c4"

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
