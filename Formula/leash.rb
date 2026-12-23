class Leash < Formula
  desc "Run a command and kill every process it started when it ends"
  homepage "https://github.com/andriykohut/leash"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andriykohut/leash/releases/download/v0.2.0/leash-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "716499a8b00b873a5599911c490aa96042fa05768504183e5ae8f8fd864f304f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/andriykohut/leash/releases/download/v0.2.0/leash-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ebc66ed71221b5fb5b91e507fa44ee949ee150d891780503e7ec9be8b555247d"
    end

    on_arm do
      url "https://github.com/andriykohut/leash/releases/download/v0.2.0/leash-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "04a2720850b813d1957f129bc35cffc93d7dbbbf9e61f0e17ac58a6e5bbaaa66"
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
