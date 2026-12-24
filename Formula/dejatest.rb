class Dejatest < Formula
  desc "Skip test runs that already happened on identical code"
  homepage "https://github.com/yakshaverdev/dejatest"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.3.0/dejatest-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "6c4316e71d25f155025c935a3b44e369e354da26e15339c94d7eb1ca7d5708a3"
    end

    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.3.0/dejatest-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "abd1109111f4bbd950e376f0d1a23fce28ced79d589a5e1dab49a63cd63b2cf0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.3.0/dejatest-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "84b6d712e0978472b0d30f9306fd4572922dd7f15a6c55a667353c182011a802"
    end

    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.3.0/dejatest-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b691aae443276c3ec4b5520db7041faee65304bf256c1bb29dc221e6d9df8486"
    end
  end

  def install
    bin.install "dejatest"
  end

  test do
    assert_match "dejatest #{version}", shell_output("#{bin}/dejatest --version")
  end
end
