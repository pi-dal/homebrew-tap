class Smashmem < Formula
  desc "Three-layer graph memory workbench (CLI, TUI, MCP, and OpenAPI) on SMASH"
  homepage "https://github.com/pi-dal/SmashMem"
  url "https://github.com/pi-dal/SmashMem/releases/download/v0.1.29/smashmem-0.1.29-darwin-universal.tar.gz"
  sha256 "89e25314acf331df992381d548be31666be359b315761da9e6e4d9b5916b6f23"
  license "MIT"

  depends_on :macos
  depends_on "postgresql@16"

  def install
    bin.install "smashmem"
  end

  def caveats
    <<~EOS
      Launch the interactive TUI (auto-starts managed PostgreSQL 16 in ~/.smashmem):
        smashmem tui

      Or run the headless daemon with REST API, /docs Explorer, and HTTP MCP:
        smashmem serve
    EOS
  end

  test do
    assert_match "smashmem #{version}", shell_output("#{bin}/smashmem version")
  end
end
