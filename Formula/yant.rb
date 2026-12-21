class Yant < Formula
  desc "AI-native (90/10) systems programming language with capability security, audited C99 crypto, and bounded autonomy"
  homepage "https://yantna.github.io/yant/"
  version "2.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yantna/yant/releases/download/v2.4.0/yant-macos-arm64.tar.gz"
      sha256 "6b22b43958b46ae253e7b8809d559cf3cabc503b809a68c2e16408b4b0bff832"
    else
      url "https://github.com/yantna/yant/releases/download/v2.4.0/yant-macos-x86_64.tar.gz"
      sha256 "582fea8568a2eb982d8b4fff036573c3dfc38a5e9c4b55a4d4d17c89dd0e3051"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yantna/yant/releases/download/v2.4.0/yant-linux-arm64.tar.gz"
      sha256 "dff7e0776ca2b58984e62f9946f4813c724e42fed1af3c726dba220a1e4967d7"
    else
      url "https://github.com/yantna/yant/releases/download/v2.4.0/yant-linux-x86_64.tar.gz"
      sha256 "9b679dd1d7d6ab850caa1f8dfb828dde8f5bf533f9cc7b57867469960a81a23b"
    end
  end

  def install
    bin.install "yant"
  end

  test do
    assert_match "yant 2.4.0", shell_output("#{bin}/yant --version")
  end
end
