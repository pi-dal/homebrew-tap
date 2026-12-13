class AgySwitch < Formula
  desc "TUI to switch the Google account used by the Antigravity CLI (agy)"
  homepage "https://github.com/pi-dal/agy-switch"
  url "https://github.com/pi-dal/agy-switch/releases/download/v0.4.0/agy-switch-0.4.0-darwin-universal.tar.gz"
  sha256 "5a7496cac6628e3f742fb15800f50dc5aff548ef5141a134583b237f1b491568"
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
