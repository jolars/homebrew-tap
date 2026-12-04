class Diplodocus < Formula
  desc "Documentation websites for polyglot software projects"
  homepage "https://diplodocus.cc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.20.0/diplodocus-aarch64-apple-darwin.tar.xz"
      sha256 "cbc16336608eb8b769984bc092ca8bde82c9097f8beb8ebba6cd7db41613bfaa"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.20.0/diplodocus-x86_64-apple-darwin.tar.xz"
      sha256 "4cf70652bd263b4dced142e941f511dd2f1f69ec8241b5b4a4f8800205663015"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.20.0/diplodocus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6e030e5babe9ea7635d7c4767e5e104eb12e1c109ab70fc988c8678c80d71fe2"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.20.0/diplodocus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "617bc981bdd58a1a27ee2424434012c49ac8d9cd98d37f4ba6c57a163e153498"
    end
  end

  def install
    bin.install "diplodocus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diplodocus --version")
  end
end
