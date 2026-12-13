class Sluice < Formula
  desc "Switch Unix pipeline flow between open and closed states"
  homepage "https://github.com/zaubermaerchen/sluice"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/sluice/releases/download/v0.3.0/sluice-v0.3.0-darwin-arm64.tar.gz"
      sha256 "8fd0e55b6afdba73a9225f324c7e714e5cef84c9bbde963309bb8b64496cf8a5"
    else
      url "https://github.com/zaubermaerchen/sluice/releases/download/v0.3.0/sluice-v0.3.0-darwin-amd64.tar.gz"
      sha256 "f9848687a5f161e2a5a3162f4b5fbcc27191a9f176b86695973a310762d1ca70"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/sluice/releases/download/v0.3.0/sluice-v0.3.0-linux-arm64.tar.gz"
      sha256 "30a73fdaefaf93f327b33ecb4310247a4b980141a30d72cf1898edd3d16483c9"
    else
      url "https://github.com/zaubermaerchen/sluice/releases/download/v0.3.0/sluice-v0.3.0-linux-amd64.tar.gz"
      sha256 "675e0250cdb950a5b3a75e4f5cdc3485bc1ff7c4b4efbd073ceb0bbdd45ff75a"
    end
  end

  def install
    bin.install "sluice"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sluice --version")
  end
end
