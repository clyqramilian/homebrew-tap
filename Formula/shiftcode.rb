class Shiftcode < Formula
  desc "OpenCode with a lean agent, for any inference runtime"
  homepage "https://github.com/clyqramilian/shiftcode"
  url "https://github.com/clyqramilian/shiftcode/releases/download/shiftcode-v0.4.0.1/shiftcode-0.4.0.1-darwin-arm64.tar.gz"
  version "0.4.0.1"
  sha256 "3b1b1076bcbc1626e4da4e92e7fd082b76372013fda7814f590c0ba440edc91d"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "shiftcode"
  end

  test do
    assert_match "shiftcode.#{version}", shell_output("#{bin}/shiftcode --version")
  end
end
