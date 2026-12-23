class Isurus < Formula
  desc "AI-native (90/10) systems programming language compiling to strict ISO C99"
  homepage "https://__ORG_ISURUSNA__.github.io/isurus/"
  version "2.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/__ORG_ISURUSNA__/isurus/releases/download/v#{version}/isurus-macos-arm64.tar.gz"
      sha256 "2810e1c22732a1cc26c63c7abf9aa1d77999e3a1cc124e02f2b929b0b63e77de"
    else
      url "https://github.com/__ORG_ISURUSNA__/isurus/releases/download/v#{version}/isurus-macos-x86_64.tar.gz"
      sha256 "45aa8fb5f6da6c4979b478e5c32fa0940861d9530302c447c93305aec2c2e97f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/__ORG_ISURUSNA__/isurus/releases/download/v#{version}/isurus-linux-arm64.tar.gz"
      sha256 "9cd1b3d42c3609c647e697033eeead9b9aac2cb7d76ea139e5348500c840ce39"
    else
      url "https://github.com/__ORG_ISURUSNA__/isurus/releases/download/v#{version}/isurus-linux-x86_64.tar.gz"
      sha256 "6a2526eb8b2e7ed215c933d5e7d5712afd2f69489f0906801c2e4017c4a0c283"
    end
  end

  def install
    bin.install "isurus"
  end

  test do
    assert_match "isurus #{version}", shell_output("#{bin}/isurus --version")
  end
end
