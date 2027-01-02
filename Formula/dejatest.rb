class Dejatest < Formula
  desc "Skip test runs that already happened on identical code"
  homepage "https://github.com/yakshaverdev/dejatest"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.7.1/dejatest-v0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "8dd28edc067d2bf54971764c314e5746326a97b757fdc02ab6375ce576767842"
    end
    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.7.1/dejatest-v0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "6b81728fedf82689866468bd6d2f174e6156075eacadc11b471a614a6e73a971"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.7.1/dejatest-v0.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf54252eba35711d30fa9b3cd877049ed2c9cf27502f213c6500432c5b121ed8"
    end
    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.7.1/dejatest-v0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec13aa477db60975ebe35312a145f3126df748b1408ee19836fef0d616f3ddb9"
    end
  end

  def install
    bin.install "dejatest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dejatest --version")
  end
end
