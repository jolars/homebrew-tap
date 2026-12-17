class Diplodocus < Formula
  desc "Documentation websites for polyglot software projects"
  homepage "https://diplodocus.cc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.23.0/diplodocus-aarch64-apple-darwin.tar.xz"
      sha256 "ff916e7a77e10baebdac84317313ef7092a3b0d62d4895809e05d74e6f7bb1c6"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.23.0/diplodocus-x86_64-apple-darwin.tar.xz"
      sha256 "a10933d2447b9d939c53dda2dd93ce85612afc06ee28b6250f5235506c74b155"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.23.0/diplodocus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d3b0b5cf4de1e8f532d88d8c9157785501c9e240043cab7759e4c058b53d78d1"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.23.0/diplodocus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9df02bf28f310d43ca2813a833c7c4b2e8f648e0e680319fc6be7c5c21bbee08"
    end
  end

  def install
    bin.install "diplodocus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diplodocus --version")
  end
end
