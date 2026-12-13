class Outage < Formula
  desc "Cut Unix pipeline flow when a condition is triggered"
  homepage "https://github.com/zaubermaerchen/outage"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/outage/releases/download/v0.6.0/outage-v0.6.0-darwin-arm64.tar.gz"
      sha256 "a23783728fac03bdebb07d05b2b350963fbc156f86d7e7e17added0c833281b2"
    else
      url "https://github.com/zaubermaerchen/outage/releases/download/v0.6.0/outage-v0.6.0-darwin-amd64.tar.gz"
      sha256 "e61f75b8224bad3e480e95a42ed77c3f2e97bf7f3fe777f3af65e76d406797b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/outage/releases/download/v0.6.0/outage-v0.6.0-linux-arm64.tar.gz"
      sha256 "afb5fda8414d990c3bb03790e092cefe078dfdd6b96a9fe844d2fa022f089e06"
    else
      url "https://github.com/zaubermaerchen/outage/releases/download/v0.6.0/outage-v0.6.0-linux-amd64.tar.gz"
      sha256 "bfe3eae11995861eaab61c0c3d6d98bcd9ea6e2ea8234cc50f924013458e4118"
    end
  end

  def install
    bin.install "outage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outage --version")
  end
end
