class AgySwitch < Formula
  desc "TUI to switch the Google account used by the Antigravity CLI (agy)"
  homepage "https://github.com/pi-dal/agy-switch"
  url "https://github.com/pi-dal/agy-switch/releases/download/v0.3.0/agy-switch-0.3.0-darwin-universal.tar.gz"
  sha256 "928f2d2603076b8134a61a8d4c73b837126ac9be85ff8ae9785ba57101c9e45f"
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
