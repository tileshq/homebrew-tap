class Tiles < Formula
  desc "Charts and dashboards in your terminal, drawn by your AI coding tool"
  homepage "https://github.com/tileshq/tiles"
  # Formulae cannot put `url` inside `on_arm` / `on_intel`, so pick the
  # release tarball for this Mac's architecture here.
  if Hardware::CPU.arm?
    url "https://github.com/tileshq/tiles/releases/download/v0.3.1/tiles-v0.3.1-aarch64-apple-darwin.tar.gz"
    sha256 "385e20692e9e870c1e5dc691e441c72ca50018cd525dbdcd22742d82d7e76da6"
  else
    url "https://github.com/tileshq/tiles/releases/download/v0.3.1/tiles-v0.3.1-x86_64-apple-darwin.tar.gz"
    sha256 "dd69f831290c0c376e7542d50715686717be847e73bd962de6febeebfb53e190"
  end
  license "FSL-1.1-ALv2"

  # Release builds pin prebuilt macOS bottles here from signed SHA256SUMS so
  # installs pour a bottle without requiring up-to-date Command Line Tools.
  # The release tarballs above are used only when no bottle tag matches or with
  # --build-from-source.
  bottle do
    root_url "https://github.com/tileshq/tiles/releases/download/v0.3.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "db7bdff2d158515b4234025ae24526102f2e4e2a80d73878fb4aa60ea8f20ed5"
    sha256 cellar: :any_skip_relocation, big_sur:       "4d2f469788e26a0d685915c4ed200c2bec54e18992995b8d44cf2562ed2c37e1"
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
    assert_match "0.3.1", shell_output("#{bin}/tiles --version")
  end
end
