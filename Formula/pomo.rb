class Pomo < Formula
  desc "Minimal Pomodoro timer for the terminal"
  homepage "https://github.com/powersagitar/pomo"
  url "https://github.com/powersagitar/pomo/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "87062b77160b4932c3e8cb4bdb09b636a6146285e8db072a71d3358f1e9533d2"
  license "GPL-3.0-only"

  bottle do
    root_url "https://github.com/powersagitar/homebrew-tap/releases/download/pomo-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "a3203e4d208a85233aa01c1b26e57411950059d1330d25719352e6305603d261"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "aff77e07266f36ad7aed914321c7a1c0ebc9dfc302271cdda7d587921d9fbfbf"
  end

  def install
    bin.install "pomo"
    doc.install "README.md"
  end

  test do
    assert_match "usage: pomo", shell_output("#{bin}/pomo 0 2>&1", 2)
  end
end
