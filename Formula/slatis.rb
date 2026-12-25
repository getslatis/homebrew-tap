# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.25.025303"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.25.025303/slatis-darwin-arm64.tar.gz"
    sha256 "70d44ade7aa9be4c8b1cb58f2f6ceda2a8cb344420615d887b72bdb5336c3140"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.25.025303/slatis-linux-amd64.tar.gz"
      sha256 "1ba63bacd262438e907813d5d4f8598ea922ab9b0dee771e72ed9502324262bd"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.25.025303/slatis-linux-arm64.tar.gz"
      sha256 "cae0961c2dcf7de53625f831ffa7991e17bd219e0c5bfdd114806b51f04bda4b"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
