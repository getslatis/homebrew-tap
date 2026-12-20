# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.20.011551"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.20.011551/slatis-darwin-arm64.tar.gz"
    sha256 "e4feb18fe6bb9d85f1140b7ceb88706dba8a94a6a77dbdd0c72247ef5080ddca"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.20.011551/slatis-linux-amd64.tar.gz"
      sha256 "9cc3b41b603f6160700ad43158e42d8a5a568746b2a211006e59fbaae14b2f97"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.20.011551/slatis-linux-arm64.tar.gz"
      sha256 "98c9b83d8e1e64d12c5977164c7c175f2644efaee54be42cac077f4087cae719"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
