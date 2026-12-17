class Pomo < Formula
  desc "Minimal Pomodoro timer for the terminal"
  homepage "https://github.com/powersagitar/pomo"
  url "https://github.com/powersagitar/pomo/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7104ba88ac89c297705a56c5cf90f256f507760d2ca4cefa67f6e1084cb4119e"
  license "GPL-3.0-only"

  def install
    bin.install "pomo"
    doc.install "README.md"
  end

  test do
    assert_match "usage: pomo", shell_output("#{bin}/pomo 0 2>&1", 2)
  end
end
