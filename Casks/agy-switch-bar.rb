cask "agy-switch-bar" do
  version "0.1.0"
  sha256 "09ae1b5c1cd228b9686eb91bf10cd01b830b459cd8254a8e614152119c3a428c"

  url "https://github.com/pi-dal/agy-switch/releases/download/bar-v#{version}/agy-switch-bar-#{version}-darwin-universal.zip"
  name "Agy Switch Bar"
  desc "Menu bar account switcher and quota viewer for Antigravity CLI"
  homepage "https://github.com/pi-dal/agy-switch"

  depends_on macos: :ventura

  app "Agy Switch Bar.app"
end
