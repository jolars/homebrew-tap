class Arity < Formula
  desc "Language server, formatter, and linter for R"
  homepage "https://arity.cc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jolars/arity/releases/download/v1.1.0/arity-aarch64-apple-darwin.tar.gz"
      sha256 "a6601f4eef1c7de016dfb8b4d7b3f2ed887c1d10b4e7f95f5e14cd02794cc2d9"
    end
    on_intel do
      url "https://github.com/jolars/arity/releases/download/v1.1.0/arity-x86_64-apple-darwin.tar.gz"
      sha256 "de5d2f72a0bf359cfadcad2db3c718126fcfbf8f79eff281d738ad8f20ef217e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/arity/releases/download/v1.1.0/arity-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e1ce88d39554b257695f0825bbf535cabea32d7d967ae90ddbf8a92714223cf"
    end
    on_intel do
      url "https://github.com/jolars/arity/releases/download/v1.1.0/arity-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60c624a957b6f15a43ee5eab9cd2f4fca3a41eb1bcf7e8b92b447228ae2336ab"
    end
  end

  def install
    bin.install "arity"
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/arity.bash"
    fish_completion.install "completions/arity.fish"
    zsh_completion.install "completions/_arity"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arity --version")
  end
end
