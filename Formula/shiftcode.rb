class Shiftcode < Formula
  desc "OpenCode with a lean agent, for any inference runtime"
  homepage "https://github.com/clyqramilian/shiftcode"
  url "https://github.com/clyqramilian/shiftcode/releases/download/shiftcode-v0.4.0/shiftcode-0.4.0-darwin-arm64.tar.gz"
  version "0.4.0"
  sha256 "038b4364d7b3f94a95139743d87e5ffcf976f8a74c0478cce39bcf54c8027b55"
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
