# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.040153"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.040153/slatis-darwin-arm64.tar.gz"
    sha256 "da08c3aa740f38c41a6abc76062c2e3702001ef3d554e79cd072fb5824bf58f4"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.040153/slatis-linux-amd64.tar.gz"
      sha256 "3fa97da9919ca90b06fc84f239b9135d87f651b3d869510c17e9d4e8903b709b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.040153/slatis-linux-arm64.tar.gz"
      sha256 "d55e821e36de7c751be3eca19eae536ba32debfbe974f162e2d8344a79301b5f"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
