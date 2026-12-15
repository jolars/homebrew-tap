class Arity < Formula
  desc "Language server, formatter, and linter for R"
  homepage "https://arity.cc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jolars/arity/releases/download/v1.0.0/arity-aarch64-apple-darwin.tar.gz"
      sha256 "e25ccd28023a31eb61a41d15383de385abee6554bb0969052a5e269c9efd3673"
    end
    on_intel do
      url "https://github.com/jolars/arity/releases/download/v1.0.0/arity-x86_64-apple-darwin.tar.gz"
      sha256 "e89e4a652e309f6ba3df5ac43d04dd3a0e82c10c23d7bedf3dabea10028be02d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/arity/releases/download/v1.0.0/arity-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45031ca119be9bdb91f35fcf99419d6f14b494341c424c812526b626dae0fa32"
    end
    on_intel do
      url "https://github.com/jolars/arity/releases/download/v1.0.0/arity-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60a4ad3f3698acc5cfeb32aee458afb426c638852617de8742a219822c12ea80"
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
