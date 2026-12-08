# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.8.210256"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.8.210256/slatis-darwin-arm64.tar.gz"
    sha256 "6f0d9c62d765342852a33b4c192411775d38c9138e06854843f175ee20d4c4dc"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.8.210256/slatis-linux-amd64.tar.gz"
      sha256 "816117278cff1701691bfcfe4204142e7f5ef90885b4ac2e9a43b9ee8cab47e6"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.8.210256/slatis-linux-arm64.tar.gz"
      sha256 "3cd892bba8f4a909f465c35f519aa052fd028132f2252d9611f99ef1919967e8"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
