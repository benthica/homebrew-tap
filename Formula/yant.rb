class Yant < Formula
  desc "AI-native (90/10) systems programming language with capability security, audited C99 crypto, and bounded autonomy"
  homepage "https://yantna.github.io/yant/"
  version "2.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yantna/yant/releases/download/v2.5.1/yant-macos-arm64.tar.gz"
      sha256 "27a8a807be07917feed9fe801c8b674754f0cbe59473db8c94f4525876255f16"
    else
      url "https://github.com/yantna/yant/releases/download/v2.5.1/yant-macos-x86_64.tar.gz"
      sha256 "563909abf4f6f8186836a4cca89b7c72c16ebb118bd789e132c8b4b8c9ed7cc1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yantna/yant/releases/download/v2.5.1/yant-linux-arm64.tar.gz"
      sha256 "d51a5b0b73ebb2d5c8c68e0510aa2b5753925be1b484e6371919f5f38f9c50cf"
    else
      url "https://github.com/yantna/yant/releases/download/v2.5.1/yant-linux-x86_64.tar.gz"
      sha256 "4b714d353a58cbeb051208aa7642e1a4b66d935b35d0d53e71efc733905c926c"
    end
  end

  def install
    bin.install "yant"
  end

  test do
    assert_match "yant 2.5.1", shell_output("#{bin}/yant --version")
  end
end
