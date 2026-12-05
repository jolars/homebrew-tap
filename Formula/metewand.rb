class Metewand < Formula
  desc "Reproducible computational benchmarks across languages"
  homepage "https://metewand.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jolars/metewand/releases/download/v0.13.0/metewand-aarch64-apple-darwin.tar.xz"
      sha256 "b577bbaa6ae4d4cdbeabaece78a7c912d15572bc07ddfde5debac9e8163c1a9b"
    end
    on_intel do
      url "https://github.com/jolars/metewand/releases/download/v0.13.0/metewand-x86_64-apple-darwin.tar.xz"
      sha256 "8d16a91b6c23d382a0b08964e628b428305102df9b8423140fb76d0d4f66dbab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/metewand/releases/download/v0.13.0/metewand-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "18d7afe098e63512211d58d1bbd343319076d26b04290ee4922c90c6f62e4f91"
    end
    on_intel do
      url "https://github.com/jolars/metewand/releases/download/v0.13.0/metewand-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7fb6a00627686d055ee6420b2a2c2d07398d957521f6e6f6749e60e707ba5e7a"
    end
  end

  def install
    bin.install "metewand"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/metewand --version")
    system bin/"metewand", "init", "benchmark"
    system bin/"metewand", "check", "--manifest", "benchmark/metewand.yaml"
  end
end
