cask "agy-switch-bar" do
  version "0.4.0"
  sha256 "8c549e986ac7140fa3b798c27f3e02b64b1db54db99da2907d03f35455f286c9"

  url "https://github.com/pi-dal/agy-switch/releases/download/bar-v#{version}/agy-switch-bar-#{version}-darwin-universal.zip"
  name "Agy Switch Bar"
  desc "Menu bar account switcher and quota viewer for Antigravity CLI"
  homepage "https://github.com/pi-dal/agy-switch"

  depends_on formula: "pi-dal/tap/agy-switch"
  depends_on macos: :ventura

  app "Agy Switch Bar.app"
end
