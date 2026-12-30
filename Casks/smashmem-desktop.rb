cask "smashmem-desktop" do
  version "0.1.11"
  sha256 "8dc870400f8f50e7f4f1c83cb9ea0affbb3e7c76deaf523e232e3d6bbe5519a6"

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
  EOS
end
