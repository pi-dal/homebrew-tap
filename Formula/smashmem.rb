class Smashmem < Formula
  desc "Three-layer graph memory workbench (CLI, TUI, MCP, and OpenAPI) on SMASH"
  homepage "https://github.com/pi-dal/SmashMem"
  url "https://github.com/pi-dal/SmashMem/releases/download/v0.1.9/smashmem-0.1.9-darwin-universal.tar.gz"
  sha256 "e2c79b9ba261bdf64709e1451095956827d6e0123cb532c813e1e4f3eccb1352"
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
