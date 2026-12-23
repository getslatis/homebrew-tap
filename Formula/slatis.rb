# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.033342"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.033342/slatis-darwin-arm64.tar.gz"
    sha256 "c518c1b4d407866c57cc0241c9650bb2b871370deb48f4780f02681b35e3b8db"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.033342/slatis-linux-amd64.tar.gz"
      sha256 "d82b19e8b53748c045bb59ee87d9577cd4eb673bb1a8b0467474fe8fa2343d52"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.033342/slatis-linux-arm64.tar.gz"
      sha256 "fc9300664dae2cb58a9d6a25b3464141a026ffcb2f8c80a5e68fd1a37007f02b"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
