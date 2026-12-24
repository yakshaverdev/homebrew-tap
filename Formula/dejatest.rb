class Dejatest < Formula
  desc "Skip test runs that already happened on identical code"
  homepage "https://github.com/yakshaverdev/dejatest"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.2.0/dejatest-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "adc5437fc4664032345124d819e23d86c680e20159d6f0028129593ff5322c3b"
    end

    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.2.0/dejatest-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "39fd73fb861c271fcb56877848ad4b0809d0e5ead674306f3b0a7be6166fe6d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.2.0/dejatest-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a8672fd88af8f444c043de1a98cc58486dbaa9560c75e6f080c020b010879d1"
    end

    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.2.0/dejatest-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3797faa1aadeca94a58bc53779570a280aa7012343533eb31d8abbdca159c918"
    end
  end

  def install
    bin.install "dejatest"
  end

  test do
    assert_match "dejatest #{version}", shell_output("#{bin}/dejatest --version")
  end
end
