class Smashmem < Formula
  desc "Three-layer graph memory workbench (CLI, TUI, MCP, and OpenAPI) on SMASH"
  homepage "https://github.com/pi-dal/SmashMem"
  url "https://github.com/pi-dal/SmashMem/releases/download/v0.1.15/smashmem-0.1.15-darwin-universal.tar.gz"
  sha256 "6f246e306b67690a5cfc62919e67e4ac41a7308ca05d80fa88382d8f9a2d75da"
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
