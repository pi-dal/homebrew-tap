cask "smashmem-desktop" do
  version "0.1.8"
  sha256 "eaa81b9f04cd91bf5242a4760c824bacbd84cfdaa67f06cf9d2f2430d1785071"

  url "https://github.com/pi-dal/SmashMem/releases/download/v#{version}/smashmem-desktop-#{version}-darwin-universal.zip"
  name "SmashMem"
  desc "Three-layer graph memory desktop workbench built on SMASH"
  homepage "https://github.com/pi-dal/SmashMem"

  depends_on formula: "pi-dal/tap/smashmem"
  depends_on macos: :ventura

  app "SmashMem.app"

  caveats <<~EOS
    SmashMem embeds the local PostgreSQL 16 + HTTP/MCP engine directly in-process.
    Open SmashMem from Applications; configuration is saved to ~/.smashmem/config.json.
    This release is ad-hoc signed and not notarized; macOS may ask to Open Anyway on first launch.
  EOS
end
