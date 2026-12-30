class Helyx < Formula
  desc "Standalone CLI for creating and managing Helyx products"
  homepage "https://github.com/yakshaverdev/helyx"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.2/helyx-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "ca7a8ee507d1012d02d0fd2335d5dd37ea2129816faeba50fb0b7e37d312cb78"
    end
    on_intel do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.2/helyx-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "bd4049c89d984837df5c1f286d6a3f5b6be43656cdfeb03581649c7956b8a06d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.2/helyx-v0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cbb39db0c3b517906e0b40035a816940569386441a8f35ecd7e8da670d6adffe"
    end
    on_intel do
      url "https://github.com/yakshaverdev/helyx/releases/download/v0.1.2/helyx-v0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0a1e2dcbfdcb2445f412476100386c444bdaae58c0f55daf343578516f8d93be"
    end
  end

  def install
    bin.install "helyx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/helyx --version")
  end
end
