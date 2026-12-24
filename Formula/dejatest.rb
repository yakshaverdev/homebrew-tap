class Dejatest < Formula
  desc "Skip test runs that already happened on identical code"
  homepage "https://github.com/yakshaverdev/dejatest"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.4.0/dejatest-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "34ce8142033a50de51b9d67dee96d7d693bbf391049500c792097cdeee4ae8a3"
    end
    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.4.0/dejatest-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "54a34f0694393476280af235c2522251c0a182e80b6c6cdc1a40bfacc68f145f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.4.0/dejatest-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d02885ee44546274f22bcfbbc71d45a9eda95f0ed2f1d2faaf2c7e2f88b6b65"
    end
    on_intel do
      url "https://github.com/yakshaverdev/dejatest/releases/download/v0.4.0/dejatest-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "814974435fa4e9b9a12017a3e0ab996c5ea9e5bc94cabb51656c671075b56e4a"
    end
  end

  def install
    bin.install "dejatest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dejatest --version")
  end
end
