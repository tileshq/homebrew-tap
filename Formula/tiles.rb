class Tiles < Formula
  desc "Charts and dashboards in your terminal, drawn by your AI coding tool"
  homepage "https://github.com/tileshq/tiles"
  # Formulae cannot put `url` inside `on_arm` / `on_intel`, so pick the
  # release tarball for this Mac's architecture here.
  if Hardware::CPU.arm?
    url "https://github.com/tileshq/tiles/releases/download/v0.3.3/tiles-v0.3.3-aarch64-apple-darwin.tar.gz"
    sha256 "0916f93f8dee797d9ab682f14e7c00bce3e4298975041afa300e8a9dd56a3a7e"
  else
    url "https://github.com/tileshq/tiles/releases/download/v0.3.3/tiles-v0.3.3-x86_64-apple-darwin.tar.gz"
    sha256 "0909a12f15b0e1bd0e95eda3ce97971ca8bc20ea1788c0ab56aabbbc95929e4b"
  end
  license "FSL-1.1-ALv2"

  # Release builds pin prebuilt macOS bottles here from signed SHA256SUMS so
  # installs pour a bottle without requiring up-to-date Command Line Tools.
  # The release tarballs above are used only when no bottle tag matches or with
  # --build-from-source.
  bottle do
    root_url "https://github.com/tileshq/tiles/releases/download/v0.3.3"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "1687f1b44919dfc54f64f57f42e64f6eb0e9fe6671707a2372cd8f112fb6f83c"
    sha256 cellar: :any_skip_relocation, big_sur:       "d3b8c0a1cb95228fbdc9ed95d545325500145e227b10f190cfdd7c0dd7dae841"
  end

  depends_on :macos

  def install
    bin.install "tiles"
  end

  def caveats
    <<~EOS
      Next, run `tiles setup`. It finds the coding tools on your PATH
      and asks once before it changes anything.
    EOS
  end

  test do
    assert_match "0.3.3", shell_output("#{bin}/tiles --version")
  end
end
