# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.7.222020"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.7.222020/slatis-darwin-arm64.tar.gz"
    sha256 "f49f45471cf49edb5bcfe196508248874af9ca69468d161e443576de6a40f670"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.7.222020/slatis-linux-amd64.tar.gz"
      sha256 "c63cdf205b0b5ffa26df65b5d00c30c14c89635a84bdece4e1e97fb242ae8148"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.7.222020/slatis-linux-arm64.tar.gz"
      sha256 "e3146b5224ca1c2bd11fb1cd16d848ce1148c1d63052516d02d26d30130c1f0e"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
