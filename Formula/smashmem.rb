class Smashmem < Formula
  desc "Three-layer graph memory workbench (CLI, TUI, MCP, and OpenAPI) on SMASH"
  homepage "https://github.com/pi-dal/SmashMem"
  url "https://github.com/pi-dal/SmashMem/releases/download/v0.1.7/smashmem-0.1.7-darwin-universal.tar.gz"
  sha256 "2b012e2d24d563e99fe57d0990e0927023e66e331080f296f09a6bd236447080"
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
