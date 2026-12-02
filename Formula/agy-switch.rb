class AgySwitch < Formula
  desc "TUI to switch the Google account used by the Antigravity CLI (agy)"
  homepage "https://github.com/pi-dal/agy-switch"
  url "https://github.com/pi-dal/agy-switch/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "860d51f50470e69a4c3a736f1f48b4b9c9a3eaff006b048663bddc2ebf187aff"
  license "MIT"

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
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
