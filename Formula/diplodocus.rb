class Diplodocus < Formula
  desc "Documentation websites for polyglot software projects"
  homepage "https://diplodocus.cc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.18.0/diplodocus-aarch64-apple-darwin.tar.xz"
      sha256 "43351340a84ab694af65cc6f8ca28e7e5ac4b762c9d8149a88d2a9378df6ea5e"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.18.0/diplodocus-x86_64-apple-darwin.tar.xz"
      sha256 "be861518690b4659df0dbf26d0372579267b69fb69e15cf8a411eaa7351c444e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.18.0/diplodocus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9e1ab073a08b1d42b8a55756df6900c5eee836160e618dd002ceae2645f2be52"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.18.0/diplodocus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "55eda0dfc701712350d97f52b3b69d5d5998fbe5298d91cc0b46ecf6521c795f"
    end
  end

  def install
    bin.install "diplodocus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diplodocus --version")
  end
end
