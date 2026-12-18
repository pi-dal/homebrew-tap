class AgySwitch < Formula
  desc "TUI to switch the Google account used by the Antigravity CLI (agy)"
  homepage "https://github.com/pi-dal/agy-switch"
  url "https://github.com/pi-dal/agy-switch/releases/download/v0.5.0/agy-switch-0.5.0-darwin-universal.tar.gz"
  sha256 "b0c9719b0074c44bc4d4ca76d9062cdf14a466996aa58e911ac9d09364a93bd6"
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
