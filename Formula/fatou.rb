class Fatou < Formula
  desc "Language server, formatter, and linter for Julia"
  homepage "https://fatou.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jolars/fatou/releases/download/v1.0.0/fatou-aarch64-apple-darwin.tar.gz"
      sha256 "282ea67dd2517de8cc26ae2d88f90cac43c86eec2a65674c137730558ff3754f"
    end
    on_intel do
      url "https://github.com/jolars/fatou/releases/download/v1.0.0/fatou-x86_64-apple-darwin.tar.gz"
      sha256 "2dba26c6e8938644593354902475b008f5d6de5b1634fca186b399778d8aaa66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/fatou/releases/download/v1.0.0/fatou-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06cf20f5330cbca49713fcaaa9cb62ab71593802edaec8199abbee0f651a4cdd"
    end
    on_intel do
      url "https://github.com/jolars/fatou/releases/download/v1.0.0/fatou-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6734d17198b253d0c20d4b7b8a5abe1805d1c06f10d7dd0fcf7ea45d2fcb7a14"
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
