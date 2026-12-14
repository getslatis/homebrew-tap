# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.14.230118"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.14.230118/slatis-darwin-arm64.tar.gz"
    sha256 "5e925ee0c6775636d76262dd379266313381c45af4d4f303deb89beda41ffe65"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.14.230118/slatis-linux-amd64.tar.gz"
      sha256 "659fd80e9a5b6190141f31888b38e0293c536de72b69a11872c48019e17aca9e"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.14.230118/slatis-linux-arm64.tar.gz"
      sha256 "359da2ba1db936c5bef2bb6c5461c00fb441593959224b34a7b80f56edc21dfa"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
