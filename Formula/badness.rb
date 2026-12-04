class Badness < Formula
  desc "Language server, formatter, and linter for LaTeX"
  homepage "https://badness.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jolars/badness/releases/download/v0.32.0/badness-aarch64-apple-darwin.tar.gz"
      sha256 "4a7bd79ca12648c4a4a7c8a308de89b7371f4a68c8208bb290d416eabb098d1c"
    end
    on_intel do
      url "https://github.com/jolars/badness/releases/download/v0.32.0/badness-x86_64-apple-darwin.tar.gz"
      sha256 "830840e527c1d2b8c652db2fe8a5585f528a01aae454a07c77217f23f5713fec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/badness/releases/download/v0.32.0/badness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10eec200e81e43cc8d976ad717087969b16766db6e86d3f48ebfbd9a51bf86b0"
    end
    on_intel do
      url "https://github.com/jolars/badness/releases/download/v0.32.0/badness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81316a99c313330fa83f0b1fe0d6388de49c3ba8ee56e2af174ae454d68f45e0"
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
