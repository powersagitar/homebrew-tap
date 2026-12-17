class Pomo < Formula
  desc "Minimal Pomodoro timer for the terminal"
  homepage "https://github.com/powersagitar/pomo"
  url "https://github.com/powersagitar/pomo/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7104ba88ac89c297705a56c5cf90f256f507760d2ca4cefa67f6e1084cb4119e"
  license "GPL-3.0-only"

  bottle do
    root_url "https://github.com/powersagitar/homebrew-tap/releases/download/pomo-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "da59e45c62466d52af943beaa93dbe6b4d7f98c8df453818654cdf49b962852e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "d80d8f119e48a5ba7622eb4ba2997ad1e1bad5cea8dc8db5d95920043fa9fc69"
  end

  def install
    bin.install "pomo"
    doc.install "README.md"
  end

  test do
    assert_match "usage: pomo", shell_output("#{bin}/pomo 0 2>&1", 2)
  end
end
