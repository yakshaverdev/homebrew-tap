class Dejatest < Formula
  desc "Skip test runs that already happened on identical code"
  homepage "https://github.com/yakshaverdev/dejatest"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.3.1/dejatest-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "c89f4335ed363c597f2a7689eb8676cefe2ac4aba333681b4f19f5d85cfe2b8d"
    end
    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.3.1/dejatest-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "f72543719d423e9a7a5d3b6ecb7adede1a2fe9a9ce7e68fb333ad82029b9802c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.3.1/dejatest-v0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18027711e8f423830d97e413c7ba36c1e7e5f4bf4176cc1e1c9aa4987fe152d4"
    end
    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.3.1/dejatest-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d6f0ea2d908d42e392b0cfbf824f9c87ee83ae2eb95566dc1426a96e77b0488"
    end
  end

  def install
    bin.install "dejatest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dejatest --version")
  end
end
