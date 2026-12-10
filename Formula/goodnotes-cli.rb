class GoodnotesCli < Formula
  desc "Local macOS CLI for Goodnotes.app read, OCR search, export, and PDF edit"
  homepage "https://github.com/pi-dal/goodnotes-cli"
  url "https://github.com/pi-dal/goodnotes-cli/releases/download/v0.1.0/goodnotes-cli-0.1.0-darwin-universal.tar.gz"
  sha256 "1952dad34017c415e4a386934d27d6490104567a867e381cf15c630be4a27160"
  license "MIT"

  depends_on :macos

  def install
    bin.install "goodnotes"
  end

  test do
    assert_match "goodnotes #{version}", shell_output("#{bin}/goodnotes version")
  end
end
