class Diplodocus < Formula
  desc "Documentation websites for polyglot software projects"
  homepage "https://diplodocus.cc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.22.0/diplodocus-aarch64-apple-darwin.tar.xz"
      sha256 "47292053eaf8b49491c702b6c66143f84e288f108c557b4b22a8139c39fc4c6f"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.22.0/diplodocus-x86_64-apple-darwin.tar.xz"
      sha256 "02678f8c7f92f01d83e12175ce016ee814e01bceec5054ff488b3bc49e151da2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.22.0/diplodocus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c5c6991936c6d3947fa936e03f02983640b01bc15d61c9ea27fcc9e17fe36463"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.22.0/diplodocus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "61a94632851157e99f677b38be4f944f1429efe4742f01162d10c81e3b161a3c"
    end
  end

  def install
    bin.install "diplodocus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diplodocus --version")
  end
end
