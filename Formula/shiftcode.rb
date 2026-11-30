class Shiftcode < Formula
  desc "opencode for local models served by MoEShift"
  homepage "https://github.com/clyqramilian/shiftcode"
  url "https://github.com/clyqramilian/shiftcode/releases/download/shiftcode-v0.1.0/shiftcode-0.1.0-darwin-arm64.tar.gz"
  version "0.1.0"
  sha256 "be7572d78f8de46262c58ed98e4b7ccaa3a574ddb769b28214843a3650f387a6"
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
