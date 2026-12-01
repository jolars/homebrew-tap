class Fatou < Formula
  desc "Language server, formatter, and linter for Julia"
  homepage "https://fatou.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jolars/fatou/releases/download/v0.28.0/fatou-aarch64-apple-darwin.tar.gz"
      sha256 "cf1d619ac1a6b1e80082af107bfee9f19e4937f6877ae3a290606777085ad846"
    end
    on_intel do
      url "https://github.com/jolars/fatou/releases/download/v0.28.0/fatou-x86_64-apple-darwin.tar.gz"
      sha256 "9e5f3819ad6e4f3412ef5e70965e70244a8f4172e4ecc917fe934168272f1375"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/fatou/releases/download/v0.28.0/fatou-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b0cbc2bbb16f37ac9b511ee5aac5d9ae6a4d26b0e7104e488971a4ad5872c56"
    end
    on_intel do
      url "https://github.com/jolars/fatou/releases/download/v0.28.0/fatou-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03c939b45612ce619aec90021c15025e656b54b4915ed19c9c8f66bd0ffdbcff"
    end
  end

  def install
    bin.install "fatou"
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/fatou.bash"
    fish_completion.install "completions/fatou.fish"
    zsh_completion.install "completions/_fatou"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fatou --version")
  end
end
