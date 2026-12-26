class Metewand < Formula
  desc "Reproducible computational benchmarks across languages"
  homepage "https://metewand.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jolars/metewand/releases/download/v0.14.0/metewand-aarch64-apple-darwin.tar.xz"
      sha256 "11981a87ef7a0ce6dac0fef733bb78eec0ecb624f458ef934beb7c6e3efc9fe1"
    end
    on_intel do
      url "https://github.com/jolars/metewand/releases/download/v0.14.0/metewand-x86_64-apple-darwin.tar.xz"
      sha256 "f120a5e06ca6406fe15dcfb0ec9395d6baaedd92be50573d652bbae1a22bdd34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jolars/metewand/releases/download/v0.14.0/metewand-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6edad8736a7a7722586171b91d2fc47e98239695eacaa5c782a05669ce945405"
    end
    on_intel do
      url "https://github.com/jolars/metewand/releases/download/v0.14.0/metewand-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "96a8137375cfff316e21f280ccdc37aae46d816c5a9368f0dea886753280d631"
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
