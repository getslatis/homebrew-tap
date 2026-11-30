# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.11.30.190125"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.11.30.190125/slatis-darwin-arm64.tar.gz"
    sha256 "673ccb1005ec4a042c31ba5c3a0d2123ed4e1885abbf786bd2f02a4c428e6416"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.11.30.190125/slatis-linux-amd64.tar.gz"
      sha256 "0bb1d9d8352cc7410ab9feb0cc0f1d60cc1148c1b70818baad66716efedd0de4"
    end
    on_arm do
      url "https://slatis.com/download/2026.11.30.190125/slatis-linux-arm64.tar.gz"
      sha256 "a6c41b3b67f2b1ed92d1a6c16d106882f0dbaae2c862f14ba3ad6f45e76c0e05"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
