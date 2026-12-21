# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.21.231230"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.21.231230/slatis-darwin-arm64.tar.gz"
    sha256 "5ddf7a76609ac838f0c3fa2da57cf54140f99f69685f2bdb3faf9b55db6bbfb0"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.21.231230/slatis-linux-amd64.tar.gz"
      sha256 "83cd5d06e024a5cff51ae0a6b7da126b07ce5c1905cb9dba71000c2cb27d7a0e"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.21.231230/slatis-linux-arm64.tar.gz"
      sha256 "d9665928695e218665fe5ba8480e445406a4d501e48228f228861643ebe23e2a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
