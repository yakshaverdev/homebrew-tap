class Dejatest < Formula
  desc "Skip test runs that already happened on identical code"
  homepage "https://github.com/yakshaverdev/dejatest"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.7.0/dejatest-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "087a7a77f96e294c7554a1b79ca2d52c4d001305025bfa487a5ddb90408fd8e3"
    end
    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.7.0/dejatest-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "adf6b52b2e1205d19492e1c5be72daa4d3dcffdd1f5e0f91d176b890fc90213c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.7.0/dejatest-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "213066d8b9d8e940af2b7d5069f6fe8e76c3c90399178004ce0c3ba4069cb678"
    end
    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.7.0/dejatest-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a7d14b3613a1915fbb39c269d62f0161060926952dd20747896ece93efa35eb"
    end
  end

  def install
    bin.install "dejatest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dejatest --version")
  end
end
