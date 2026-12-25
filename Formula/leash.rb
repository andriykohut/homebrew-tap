class Leash < Formula
  desc "Run a command and kill every process it started when it ends"
  homepage "https://github.com/andriykohut/leash"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andriykohut/leash/releases/download/v0.2.1/leash-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "9960d3ad5ad6502e372bf9d70b15b5f0c99d78e330b05725ab969689be115e38"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andriykohut/leash/releases/download/v0.2.1/leash-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "501127213b9346e361d74b66d78a466b59901dd4f4b578aa3408f618ca302d1e"
    end

    on_arm do
      url "https://github.com/andriykohut/leash/releases/download/v0.2.1/leash-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a49f299ca458a25efcabe18d821278f835b151086816b0772f7e40b9ce50a4fc"
    end
  end

  def install
    bin.install "leash"
    bash_completion.install "completions/leash.bash" => "leash"
    zsh_completion.install "completions/_leash"
    fish_completion.install "completions/leash.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leash --version")
  end
end
