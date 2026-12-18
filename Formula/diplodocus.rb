class Diplodocus < Formula
  desc "Documentation websites for polyglot software projects"
  homepage "https://diplodocus.cc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.23.1/diplodocus-aarch64-apple-darwin.tar.xz"
      sha256 "ea3f1237b2d8cdf518bd935be1e72829bed965e3b5b278c4f6b18e7b22785818"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.23.1/diplodocus-x86_64-apple-darwin.tar.xz"
      sha256 "7ddf7c5d329479e33b8f90ab7e318bf607d6c9d38fb10b94276d7a480d875b1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.23.1/diplodocus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e941901450d67b89eb407ca00547b1fcfd17d0c91dcd307ae8895b92e64ba1e6"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.23.1/diplodocus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c44d435be1e5b35bb2ad44cedc28c16d33a79ed26d6f4e81c45c9913bf8487ad"
    end
  end

  def install
    bin.install "diplodocus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diplodocus --version")
  end
end
