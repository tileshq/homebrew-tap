class Tiles < Formula
  desc "Charts and dashboards in your terminal, drawn by your AI coding tool"
  homepage "https://github.com/tileshq/tiles"
  # Formulae cannot put `url` inside `on_arm` / `on_intel`, so pick the
  # release tarball for this Mac's architecture here.
  if Hardware::CPU.arm?
    url "https://github.com/tileshq/tiles/releases/download/v0.2.2/tiles-v0.2.2-aarch64-apple-darwin.tar.gz"
    sha256 "c484da8aaff90353e130e06bc7edb293ae0c582cb103c7beccdff9c0ae65b311"
  else
    url "https://github.com/tileshq/tiles/releases/download/v0.2.2/tiles-v0.2.2-x86_64-apple-darwin.tar.gz"
    sha256 "d7684232e4101df21821c96400304ee27d56ec7626ae9386e690356ed4d4e3e1"
  end
  license "FSL-1.1-ALv2"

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
    assert_match "0.2.2", shell_output("#{bin}/tiles --version")
  end
end
