class Leash < Formula
  desc "Run a command and kill every process it started when it ends"
  homepage "https://github.com/andriykohut/leash"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andriykohut/leash/releases/download/v0.1.1/leash-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "49a2eecfce78d9e0e93dd2e85b1f152be300f87b5e34fef997c45eabdb7b71b6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andriykohut/leash/releases/download/v0.1.1/leash-v0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "693682b0a4ac652555b3072b0cce670617501a31853ca98635180d6dcb007b34"
    end

    on_arm do
      url "https://github.com/andriykohut/leash/releases/download/v0.1.1/leash-v0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7990be44b973d7f8ec6d128d40420e34d604f0f584f34ce0218f311f6c1d1d1f"
    end
  end

  def install
    bin.install "leash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leash --version")
  end
end
