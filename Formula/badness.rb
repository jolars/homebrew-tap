class Badness < Formula
  desc "Language server, formatter, and linter for LaTeX"
  homepage "https://badness.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jolars/badness/releases/download/v0.31.0/badness-aarch64-apple-darwin.tar.gz"
      sha256 "33251a7002812eaf7dcd889a46f8cda23930ef6a8c4bade5939520fc433064b0"
    end
    on_intel do
      url "https://github.com/jolars/badness/releases/download/v0.31.0/badness-x86_64-apple-darwin.tar.gz"
      sha256 "ccf21074130c238b179e7c8bdfe646ae1ec367e4945d7032b804f923a4c4a50e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/badness/releases/download/v0.31.0/badness-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b59de8f108cfe0e229ead765867e6851be8ef39746b47f897f583a26ec23543d"
    end
    on_intel do
      url "https://github.com/jolars/badness/releases/download/v0.31.0/badness-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d3ec39f80fafb8f87a194b6d4af27c174ae69d06dbbde2d9136595151c6260e"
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
