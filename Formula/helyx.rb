class Helyx < Formula
  desc "Standalone CLI for creating and managing Helyx products"
  homepage "https://github.com/yakshaverdev/helyx"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.1/helyx-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "60f201209e4ad724c71f62d6411870deaa6bc287fd5b51fe4f3d5698227fdb5c"
    end
    on_intel do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.1/helyx-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "b020b44209a1df0a15ab6e74191db4da8f9d4fec344ec5449a73577128da0aa7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.1/helyx-v0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "57f934415976cb5c231b1551bc0a5533bc86fac8c32a2e8fcfd83a9e99d7e72f"
    end
    on_intel do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.1/helyx-v0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ea29211d8793aede3cc1d249b03de9581334326c5c030e8c000950e3dc22241e"
    end
  end

  def install
    bin.install "helyx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/helyx --version")
  end
end
