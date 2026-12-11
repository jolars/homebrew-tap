class Diplodocus < Formula
  desc "Documentation websites for polyglot software projects"
  homepage "https://diplodocus.cc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.22.1/diplodocus-aarch64-apple-darwin.tar.xz"
      sha256 "8691a97e897e8059b60df67b8b5088474a1b1379c6ecf60304aa110f8db2a44a"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.22.1/diplodocus-x86_64-apple-darwin.tar.xz"
      sha256 "384a5ad76296725974a0cd74a9254e0f098c025a3d427e1ad6d8de610cdd7153"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/diplodocus/releases/download/v0.22.1/diplodocus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8651f52c9ee8332e5764c1223c97977a9040358fa3c0807daf47f26d46890f08"
    end
    on_intel do
      url "https://github.com/jolars/diplodocus/releases/download/v0.22.1/diplodocus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "480cb40f5c8b4c2dda401a809701df5bdaf93da77ef7304b0c3eae72e1959258"
    end
  end

  def install
    bin.install "diplodocus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diplodocus --version")
  end
end
