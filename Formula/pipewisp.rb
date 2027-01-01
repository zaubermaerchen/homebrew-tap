class Pipewisp < Formula
  desc "React to Unix pipeline lifecycle transitions with hooks"
  homepage "https://github.com/zaubermaerchen/pipewisp"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/pipewisp/releases/download/v0.8.1/pipewisp_v0.8.1_darwin_arm64.tar.gz"
      sha256 "7fa4e6d7bae9aa3113a295ebaf49c142550fcc6c891e09ecb13bd23f7c0a3232"
    else
      url "https://github.com/zaubermaerchen/pipewisp/releases/download/v0.8.1/pipewisp_v0.8.1_darwin_amd64.tar.gz"
      sha256 "19e729eed2f9b5f4a390423066cf8235101058ec7159cdb09aeaeaf41b6383d6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/pipewisp/releases/download/v0.8.1/pipewisp_v0.8.1_linux_arm64.tar.gz"
      sha256 "d2d055002a611b3dc5ee94a33d8b795b30ea969007fa6e2d71348662e69e17c1"
    else
      url "https://github.com/zaubermaerchen/pipewisp/releases/download/v0.8.1/pipewisp_v0.8.1_linux_amd64.tar.gz"
      sha256 "b3baf2df61a9295ea9a02e6bc4313206f8349d1ced2cfb41df498183e487407e"
    end
  end

  def install
    bin.install "pipewisp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pipewisp --version")
  end
end
