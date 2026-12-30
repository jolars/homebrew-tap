class Fatou < Formula
  desc "Language server, formatter, and linter for Julia"
  homepage "https://fatou.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jolars/fatou/releases/download/v1.0.2/fatou-aarch64-apple-darwin.tar.gz"
      sha256 "0b9adcc822243a9932ed2a8feabcde1039d6dfeba4b72b9269aaf1705611d007"
    end
    on_intel do
      url "https://github.com/jolars/fatou/releases/download/v1.0.2/fatou-x86_64-apple-darwin.tar.gz"
      sha256 "461bb064e1f9baf1dc90bc7f7d54146f76f0c0b6c953e17eda9df7802fc1d056"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/fatou/releases/download/v1.0.2/fatou-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "27cc76d852b02e218bcfa96808c984ad274cc80a62d5dfb6f91191f8e74c80ff"
    end
    on_intel do
      url "https://github.com/jolars/fatou/releases/download/v1.0.2/fatou-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "293b58852f03d8bfde5485617fbd81675638a5b64259975f7cf8488f51ad9abf"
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
