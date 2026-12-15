class Pipewisp < Formula
  desc "React to Unix pipeline lifecycle transitions with hooks"
  homepage "https://github.com/zaubermaerchen/pipewisp"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/pipewisp/releases/download/v0.8.0/pipewisp_v0.8.0_darwin_arm64.tar.gz"
      sha256 "7d7cc1c5b23bc7000c57dac40e6874bdf56b88b42dd79d7e6fa9b6f99095f2b4"
    else
      url "https://github.com/zaubermaerchen/pipewisp/releases/download/v0.8.0/pipewisp_v0.8.0_darwin_amd64.tar.gz"
      sha256 "d93c2b5f9beec2db4bcb104738ddde4c31931f9dc46d873ff458ae26110c6a4b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/pipewisp/releases/download/v0.8.0/pipewisp_v0.8.0_linux_arm64.tar.gz"
      sha256 "87673982facf6dc0be2c1f776c59c7d918fa30197c5e32419a00720c37c8278f"
    else
      url "https://github.com/zaubermaerchen/pipewisp/releases/download/v0.8.0/pipewisp_v0.8.0_linux_amd64.tar.gz"
      sha256 "b8e1ebb94a7d00ff35f16327b008d8e1e0390f039f0ad1c01c5019f7341eb028"
    end
  end

  def install
    bin.install "pipewisp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pipewisp --version")
  end
end
