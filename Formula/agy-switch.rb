class AgySwitch < Formula
  desc "TUI to switch the Google account used by the Antigravity CLI (agy)"
  homepage "https://github.com/pi-dal/agy-switch"
  url "https://github.com/pi-dal/agy-switch/releases/download/v0.1.0/agy-switch-0.1.0-darwin-universal.tar.gz"
  sha256 "7c62a8be23b5bfaf3fbfe469de0b079cf219ffffe15fa732c08a9f98a7d81538"
  license "MIT"

  depends_on :macos

  def install
    bin.install "agy-switch"
  end

  def caveats
    <<~EOS
      agy-switch is not an official Antigravity feature. Read the "Terms of use"
      section of #{homepage} before use; use it only with your own accounts.
    EOS
  end

  test do
    assert_match "agy-switch #{version}", shell_output("#{bin}/agy-switch version")
  end
end
