class Fatou < Formula
  desc "Language server, formatter, and linter for Julia"
  homepage "https://fatou.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jolars/fatou/releases/download/v1.0.1/fatou-aarch64-apple-darwin.tar.gz"
      sha256 "50f1854ecb4309ac0fd8950c5fd469d75f26bd14719ded97581178535d7277c1"
    end
    on_intel do
      url "https://github.com/jolars/fatou/releases/download/v1.0.1/fatou-x86_64-apple-darwin.tar.gz"
      sha256 "451ced686170f4b692010be03e89a3f4100954594292d090ef84951735908b30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/fatou/releases/download/v1.0.1/fatou-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "991dd196b4dd07fcd76a46eaf5b7ef9d343d5f8dbd5fe3508908535e1c625e24"
    end
    on_intel do
      url "https://github.com/jolars/fatou/releases/download/v1.0.1/fatou-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "151b8dcbe3ef300cbaca9c14d824e442e4e2df0efd5d6bcb5760d179b6318b92"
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
