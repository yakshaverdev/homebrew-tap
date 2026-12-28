class Helyx < Formula
  desc "Standalone CLI for creating and managing Helyx products"
  homepage "https://github.com/yakshaverdev/helyx"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.0/helyx-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "505c507978af038d89d0a8d900d8d23a0df4c7b51e002e17d1e768e1121d2ff0"
    end
    on_intel do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.0/helyx-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "86b75d2ef0caee25a32852aef71f91e8125e7e9381507e42949cf043994aaa13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.0/helyx-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5160fd473caa1e55eb0ae564e33177482fdae677d828170d9ad06f64cb190d57"
    end
    on_intel do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.0/helyx-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "07c3a00ab20696498d8bef92902cbc6bf8934a7a67bfbb688da6fe4f83c90291"
    end
  end

  def install
    bin.install "helyx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/helyx --version")
  end
end
