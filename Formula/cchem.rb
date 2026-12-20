class Cchem < Formula
  desc "High-performance cheminformatics engine in plain C11"
  homepage "https://vitruves.github.io/cchem/"
  url "https://github.com/Vitruves/cchem/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "b2506703adc00a1d275da0fbbae673aa2b9462082721a45eed871cf9c1254dc3"
  license "Apache-2.0"
  head "https://github.com/Vitruves/cchem.git", branch: "main"

  depends_on "cmake" => :build
  depends_on "pkgconf" => :build
  depends_on "cairo"
  depends_on "jpeg-turbo"
  depends_on "lz4"
  depends_on "zstd"

  uses_from_macos "zlib"

  resource "carquet" do
    url "https://github.com/Vitruves/carquet/archive/de33c85c320ccff1b9a90d4fb2af33a4f6d87513.tar.gz"
    sha256 "03c04b6d66d5e7bf0fda15be384bc8ae5ef231e09b69f6e591423debdde1bc06"
  end

  def install
    resource("carquet").stage(buildpath/"vendor/carquet")

    args = %W[
      -DCMAKE_BUILD_TYPE=Release
      -DENABLE_NATIVE_ARCH=OFF
      -DFETCHCONTENT_SOURCE_DIR_CARQUET=#{buildpath}/vendor/carquet
      -DFETCHCONTENT_UPDATES_DISCONNECTED=ON
    ]

    system "cmake", "-S", ".", "-B", "build", *args, *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match "cchem version", shell_output("#{bin}/cchem --version")
    assert_equal "CCO", shell_output("#{bin}/cchem canonicalize -S 'OCC'").strip
    out = shell_output("#{bin}/cchem compute -S 'CCO' -d MolecularWeight")
    assert_match "46.069", out
  end
end
