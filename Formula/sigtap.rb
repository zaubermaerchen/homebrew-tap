class Sigtap < Formula
  desc "Emit Unix signals as JSON Lines"
  homepage "https://github.com/zaubermaerchen/sigtap"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/sigtap/releases/download/v0.1.0/sigtap_v0.1.0_darwin_arm64.tar.gz"
      sha256 "9e26002fb5792e464ebd2075a84445450780d7c26e300bba4a8b4c132568d9eb"
    else
      url "https://github.com/zaubermaerchen/sigtap/releases/download/v0.1.0/sigtap_v0.1.0_darwin_amd64.tar.gz"
      sha256 "18634e1f70625cefcb9cffcf393902bd2f5bfb2097a1f62e788ea997cc4ebc1a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/sigtap/releases/download/v0.1.0/sigtap_v0.1.0_linux_arm64.tar.gz"
      sha256 "3206ddef0bd860b7995effcda89f3aafc44e358ea6a81c05b072466344962e5e"
    else
      url "https://github.com/zaubermaerchen/sigtap/releases/download/v0.1.0/sigtap_v0.1.0_linux_amd64.tar.gz"
      sha256 "15b2f8ff981466624f984066cca3bd66f603787abd6fde2afef413bbb8fe1e7d"
    end
  end

  def install
    bin.install "sigtap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sigtap --version")
  end
end
