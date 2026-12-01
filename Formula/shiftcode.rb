class Shiftcode < Formula
  desc "opencode for local models served by MoEShift"
  homepage "https://github.com/clyqramilian/shiftcode"
  url "https://github.com/clyqramilian/shiftcode/releases/download/shiftcode-v0.2.0/shiftcode-0.2.0-darwin-arm64.tar.gz"
  version "0.2.0"
  sha256 "021c39d6568b2586349c63f4d7ff2a3132425b3f2ae9f4c31de67b86b3f575d4"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "shiftcode"
  end

  test do
    assert_match "shiftcode v#{version}", shell_output("#{bin}/shiftcode --version")
  end
end
