class Tiles < Formula
  desc "Charts and dashboards in your terminal, drawn by your AI coding tool"
  homepage "https://github.com/tileshq/tiles"
  # Formulae cannot put `url` inside `on_arm` / `on_intel`, so pick the
  # release tarball for this Mac's architecture here.
  if Hardware::CPU.arm?
    url "https://github.com/tileshq/tiles/releases/download/v0.2.1/tiles-v0.2.1-aarch64-apple-darwin.tar.gz"
    sha256 "9057bc070595fe497ba65465d4552e38c93c380c3598ad3612b3348e884283b8"
  else
    url "https://github.com/tileshq/tiles/releases/download/v0.2.1/tiles-v0.2.1-x86_64-apple-darwin.tar.gz"
    sha256 "5dd95ce239da1c9cf117fed6c6413fbdb3f0078badcb173743328a5fd560dbdd"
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
    assert_match "0.2.1", shell_output("#{bin}/tiles --version")
  end
end
