class Diplodocus < Formula
  desc "Documentation websites for polyglot software projects"
  homepage "https://diplodocus.cc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.24.0/diplodocus-aarch64-apple-darwin.tar.xz"
      sha256 "e29693bd155539f0df23dae053572d3732a3d81982655f6bf4a62300a0add446"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.24.0/diplodocus-x86_64-apple-darwin.tar.xz"
      sha256 "387165b0ab6d3144300222442752ad24171282e3760b753af26cc759f90c1e27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.24.0/diplodocus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "eab4af4b6785490de3216a4426d12b971883a03b853ed6ed77f6daa1e270ec55"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.24.0/diplodocus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c231e1a414ee0e2f26333793a2100c5651de7fd22bd0590fbad4b107628c5877"
    end
  end

  def install
    bin.install "diplodocus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diplodocus --version")
  end
end
