cask "agy-switch-bar" do
  version "0.2.0"
  sha256 "997794f69835e313028a96547960e7ceeb4b87bdd4fb8ec8dd6d6857e071bfbd"

  url "https://github.com/pi-dal/agy-switch/releases/download/bar-v#{version}/agy-switch-bar-#{version}-darwin-universal.zip"
  name "Agy Switch Bar"
  desc "Menu bar account switcher and quota viewer for Antigravity CLI"
  homepage "https://github.com/pi-dal/agy-switch"

  depends_on formula: "pi-dal/tap/agy-switch"
  depends_on macos: :ventura

  app "Agy Switch Bar.app"
end
