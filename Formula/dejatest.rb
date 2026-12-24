class Dejatest < Formula
  desc "Skip test runs that already happened on identical code"
  homepage "https://github.com/yakshaverdev/dejatest"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.5.0/dejatest-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "39202eda0848d5276bdd7950952e1c439eab6b5bcaf994a6ee3889c671fff0a5"
    end
    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.5.0/dejatest-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "376ab75c468ccda9f7b130a79ae31b668a4e3b791e3bfd8b695ee0af73466f70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.5.0/dejatest-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b44ef6523b14c7efa92b0ab6d944a2b191d5c2d7446ee78e37f43b62dd6331ce"
    end
    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.5.0/dejatest-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ea05421b638253d2c14dc835948ecc4aa963be29d660757ec09b5a65377f4fb"
    end
  end

  def install
    bin.install "dejatest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dejatest --version")
  end
end
