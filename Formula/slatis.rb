# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.10.042131"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.10.042131/slatis-darwin-arm64.tar.gz"
    sha256 "4f081fe5cdc1e7f970d1204d2f68904771da9125b8b2df7b6a4516b443308854"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.10.042131/slatis-linux-amd64.tar.gz"
      sha256 "881819cfe0e1c92b13a5a4871359bf8aed9e2a3a8bee6efb4fe773a4043b7678"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.10.042131/slatis-linux-arm64.tar.gz"
      sha256 "a79ee05aa0fcb2073a83cb140cb51bb77c005abe31de8cb9f25dee6eb344cb65"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
