class Diplodocus < Formula
  desc "Documentation websites for polyglot software projects"
  homepage "https://diplodocus.cc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.21.0/diplodocus-aarch64-apple-darwin.tar.xz"
      sha256 "59703a629aa640d4cdce37646e0fe7cf788ebc03934f2f61ac5a85a766c4bc20"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.21.0/diplodocus-x86_64-apple-darwin.tar.xz"
      sha256 "fb02dc01a04b60dfe0f5bd5719e1e53f7a46dd6250ddf0d181a938e4d2833bb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.21.0/diplodocus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "03ac80d069e2d8635c99b158eab5983610f8803f3f2eec946f773d0360d35d72"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.21.0/diplodocus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3616317e1d621dbb1728639f5c95694a4262cabad28459d1dbb920a5d3bd1f21"
    end
  end

  def install
    bin.install "diplodocus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diplodocus --version")
  end
end
