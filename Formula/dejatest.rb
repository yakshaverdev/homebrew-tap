class Dejatest < Formula
  desc "Skip test runs that already happened on identical code"
  homepage "https://github.com/yakshaverdev/dejatest"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.1.0/dejatest-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "1a507f479f0e25d3746fe08be75fd898e6adb89c5b436aa7bf80b50213da806c"
    end

    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.1.0/dejatest-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "053ba424efbce533f00b4c74f4b5f229196e553f57a078ae4a37b962ac651685"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.1.0/dejatest-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "02d888fde3940d6e142dd7a898abb3eb2020df13aed79f1443991568bd8affbc"
    end

    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.1.0/dejatest-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c35cc0364045393eb787b0dbb216bdbbab94f04518895bd2ebc590fc273dd1d"
    end
  end

  def install
    bin.install "dejatest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dejatest --version")
  end
end
