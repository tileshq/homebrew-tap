class Tiles < Formula
  desc "Charts and dashboards in your terminal, drawn by your AI coding tool"
  homepage "https://github.com/tileshq/tiles"
  # Formulae cannot put `url` inside `on_arm` / `on_intel`, so pick the
  # release tarball for this Mac's architecture here.
  if Hardware::CPU.arm?
    url "https://github.com/tileshq/tiles/releases/download/v0.3.2/tiles-v0.3.2-aarch64-apple-darwin.tar.gz"
    sha256 "cd561219f7035ed92511e08de4428d3fc58de5f86913090c1ae675ad383d8cf7"
  else
    url "https://github.com/tileshq/tiles/releases/download/v0.3.2/tiles-v0.3.2-x86_64-apple-darwin.tar.gz"
    sha256 "b1d6974b862ed72ed090763f76e2622183e36db4d185aaf17239b6297a9c57c4"
  end
  license "FSL-1.1-ALv2"

  # Release builds pin prebuilt macOS bottles here from signed SHA256SUMS so
  # installs pour a bottle without requiring up-to-date Command Line Tools.
  # The release tarballs above are used only when no bottle tag matches or with
  # --build-from-source.
  bottle do
    root_url "https://github.com/tileshq/tiles/releases/download/v0.3.2"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d2d850d9716c49d0b932c82707193ce2332d55450cad459fb01aa714384163e3"
    sha256 cellar: :any_skip_relocation, big_sur:       "968ae9b0ab8cb6737669f6f0317389869bd4b5fd0c6bd40bf913724b936685f2"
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
    assert_match "0.3.2", shell_output("#{bin}/tiles --version")
  end
end
