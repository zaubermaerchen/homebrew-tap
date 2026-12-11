class Dam < Formula
  desc "Hold Unix pipeline flow until release conditions are satisfied"
  homepage "https://github.com/zaubermaerchen/dam"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/dam/releases/download/v0.6.0/dam_v0.6.0_darwin_arm64.tar.gz"
      sha256 "c0b90988de863d715b7a735517fe6239c7becfa8eb180f60fac7a5fbc58b6524"
    else
      url "https://github.com/zaubermaerchen/dam/releases/download/v0.6.0/dam_v0.6.0_darwin_amd64.tar.gz"
      sha256 "4db074dd101a900a9f5ebf34984b125196fd7aa75c658ba2028f88ca4477f717"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/dam/releases/download/v0.6.0/dam_v0.6.0_linux_arm64.tar.gz"
      sha256 "f9db133a7ab95dd48f7e90e0e74baa60f657fb1972e58d54ca96746d492892da"
    else
      url "https://github.com/zaubermaerchen/dam/releases/download/v0.6.0/dam_v0.6.0_linux_amd64.tar.gz"
      sha256 "4e9a9b56a659bae899edbed205aadd0638345bd03f575573b15a66be32e8f988"
    end
  end

  def install
    bin.install "dam"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dam --version")
  end
end
