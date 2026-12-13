cask "agy-switch-bar" do
  version "0.3.0"
  sha256 "39d9dc7e17e0ba97d40b72a1d3f8440232c1d142fd53a372df028b29fbaa19ad"

  url "https://github.com/pi-dal/agy-switch/releases/download/bar-v#{version}/agy-switch-bar-#{version}-darwin-universal.zip"
  name "Agy Switch Bar"
  desc "Menu bar account switcher and quota viewer for Antigravity CLI"
  homepage "https://github.com/pi-dal/agy-switch"

  depends_on formula: "pi-dal/tap/agy-switch"
  depends_on macos: :ventura

  app "Agy Switch Bar.app"
end
