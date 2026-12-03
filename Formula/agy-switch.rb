class AgySwitch < Formula
  desc "TUI to switch the Google account used by the Antigravity CLI (agy)"
  homepage "https://github.com/pi-dal/agy-switch"
  url "https://github.com/pi-dal/agy-switch/releases/download/v0.2.0/agy-switch-0.2.0-darwin-universal.tar.gz"
  sha256 "29a5aa78303060868e6e24a43f063bd2fa0122891b5ad9769b803fcbcb639035"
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
