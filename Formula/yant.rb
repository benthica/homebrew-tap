class Yant < Formula
  desc "AI-native (90/10) systems programming language compiling to strict ISO C99"
  homepage "https://yantna.github.io/yant/"
  version "2.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yantna/yant/releases/download/v2.6.0/yant-macos-arm64.tar.gz"
      sha256 "bf58c13781dfb28bf2237f1ba5863cb5c3d22c79cebf1d78959a9a9331043fbf"
    else
      url "https://github.com/yantna/yant/releases/download/v2.6.0/yant-macos-x86_64.tar.gz"
      sha256 "6c0686cf2a479ee4542a755907642787cb3b24e9c3e271701a510c9290b250a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yantna/yant/releases/download/v2.6.0/yant-linux-arm64.tar.gz"
      sha256 "eb9a675904d7fccd3de2c9d4e6984f1fd18d5d63785ba8110682ce260f588f2a"
    else
      url "https://github.com/yantna/yant/releases/download/v2.6.0/yant-linux-x86_64.tar.gz"
      sha256 "8ec8bdf612b1294ebcdc8975cf2499bef4616f2d56a5ad6b2802f4885b2ac0e9"
    end
  end

  def install
    bin.install "yant"
  end

  test do
    assert_match "yant 2.6.0", shell_output("#{bin}/yant --version")
  end
end
