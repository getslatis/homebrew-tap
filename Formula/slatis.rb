# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.193708"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.193708/slatis-darwin-arm64.tar.gz"
    sha256 "5ab9bd697b92df708f27b5784933e2dc057ead7c90f1b8871dfa3603882252b9"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.193708/slatis-linux-amd64.tar.gz"
      sha256 "09960c11c44ebf98db0f2b421aee9a5c916d26a031983510f8042ddf293842c3"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.193708/slatis-linux-arm64.tar.gz"
      sha256 "2fec2058f5a420b15d8cf4d934e79917c6752418129b65afe87f8f88743d3896"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
