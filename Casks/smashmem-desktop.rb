cask "smashmem-desktop" do
  version "0.1.20"
  sha256 "88de5596bbc276cccf31452bc8d6f3b77e00848d63a537fabc5dae97bb91942b"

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
