class Khsier < Formula
  desc "Small stream-boundary observer for Unix pipelines"
  homepage "https://github.com/zaubermaerchen/khsier"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/khsier/releases/download/v0.9.0/khsier_v0.9.0_darwin_arm64.tar.gz"
      sha256 "ca4e7208ca1d35a345987c6ea32ca27113180e53b34059b12d80363aa8c9a153"
    else
      url "https://github.com/zaubermaerchen/khsier/releases/download/v0.9.0/khsier_v0.9.0_darwin_amd64.tar.gz"
      sha256 "b24f160686613049029ed729b12ff3b8286631bf9ce684b770a56ee08826532f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zaubermaerchen/khsier/releases/download/v0.9.0/khsier_v0.9.0_linux_arm64.tar.gz"
      sha256 "fc19c7444e0b631ce35ea57563882d4c6ca894c812235a7de67699063ad00458"
    else
      url "https://github.com/zaubermaerchen/khsier/releases/download/v0.9.0/khsier_v0.9.0_linux_amd64.tar.gz"
      sha256 "7e8694fb5adaaf67c05bbe533286f5db1db1c6a7cc7156536f98ef4adbcd78d4"
    end
  end

  def install
    bin.install "khsier"
  end

  test do
    assert_equal "hello", pipe_output("#{bin}/khsier 2>/dev/null", "hello")
  end
end
