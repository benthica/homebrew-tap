class UrLang < Formula
  desc "Ur compiler with capability checks, contracts and an embedded C runtime"
  homepage "https://dek1billiontoken.github.io/ur/"
  version "1.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dek1billiontoken/ur/releases/download/v#{version}/ur-macos-arm64.tar.gz"
      sha256 "2491f89eb0832097fe372e5e701be54fc74e9b69d1920aeba15ae45cfa337917"
    else
      url "https://github.com/dek1billiontoken/ur/releases/download/v#{version}/ur-macos-x86_64.tar.gz"
      sha256 "b089bb7b38deb8f61c71bcdfe8888a219ebb0505cded1612020f149384aa27da"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dek1billiontoken/ur/releases/download/v#{version}/ur-linux-arm64.tar.gz"
      sha256 "5a0e26e3369e4c49a3992d464fc204a406ad1205ebd9c4274b56e814c308b67f"
    else
      url "https://github.com/dek1billiontoken/ur/releases/download/v#{version}/ur-linux-x86_64.tar.gz"
      sha256 "52523b91dc0ddaab9f5bddae8bb55e6b2ab3fc279c0ceb382761e4f05bac6ba6"
    end
  end

  def install
    bin.install "ur"
    pkgshare.install "hello.ur"
  end

  test do
    assert_equal "ur #{version}", shell_output("#{bin}/ur --version").strip
    assert_equal "hello from Ur v0.1", shell_output("#{bin}/ur run #{pkgshare}/hello.ur").strip
  end
end
