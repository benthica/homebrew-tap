class Isurus < Formula
  desc "Systems language compiler with capability checks, contracts, and C99 codegen"
  homepage "https://benthica.github.io/isurus/"
  version "3.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/benthica/isurus/releases/download/v#{version}/isurus-macos-arm64.tar.gz"
      sha256 "e0963aea9d0873b2ab0fdd77b53fd6b234293b72e4959be9f40bca34b0f6a3e6"
    end

    on_intel do
      url "https://github.com/benthica/isurus/releases/download/v#{version}/isurus-macos-x86_64.tar.gz"
      sha256 "7bc6477de3c9ff7badc6ae00df55ef41db017826e24c644d99cb09469e2656ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/benthica/isurus/releases/download/v#{version}/isurus-linux-arm64.tar.gz"
      sha256 "282a4d0ec649733e6b15eee768560cf0cecbbad88b1fcd206d4cabd6ae2ecb46"
    end

    on_intel do
      url "https://github.com/benthica/isurus/releases/download/v#{version}/isurus-linux-x86_64.tar.gz"
      sha256 "eab91fadc9cca2ebbecd9af9f145728a10d40103622b785e5cf576be2d70d4c7"
    end
  end

  def install
    bin.install "isurus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/isurus --version")
  end
end
