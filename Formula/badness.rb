class Badness < Formula
  desc "Language server, formatter, and linter for LaTeX"
  homepage "https://badness.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jolars/badness/releases/download/v1.0.0/badness-aarch64-apple-darwin.tar.gz"
      sha256 "bc1aaedeeb9b42bd13ebb1d6f84c77e2fd5f76ff4c86835395998ee5baa3253c"
    end
    on_intel do
      url "https://github.com/jolars/badness/releases/download/v1.0.0/badness-x86_64-apple-darwin.tar.gz"
      sha256 "0bf28a638a396a6c324ebc83d8fa0e47c67e0d0948a82adeb5fb1de9cd828442"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/badness/releases/download/v1.0.0/badness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec7b3ccb4e5e74c157a19fd805f98a21e41bc8edc2dcdafccaf2f76a87fe2517"
    end
    on_intel do
      url "https://github.com/jolars/badness/releases/download/v1.0.0/badness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ca634b90464c012c714f4e42f7cfbef9ce8d5737750fdb06963664f45d830879"
    end
  end

  def install
    bin.install "badness"
    # Man pages and completions ship in the tarball from the first release built
    # with the bundling packages.yml; guard so the formula also installs cleanly
    # against older releases that carried only the binary.
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/badness.bash" if File.exist?("completions/badness.bash")
    fish_completion.install "completions/badness.fish" if File.exist?("completions/badness.fish")
    zsh_completion.install "completions/_badness" if File.exist?("completions/_badness")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/badness --version")
  end
end
