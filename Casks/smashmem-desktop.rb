cask "smashmem-desktop" do
  version "0.1.0"
  sha256 "12e211bd6926564154325151a1b7a531772937d5cc0eff906b9d40e9fa15338f"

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
