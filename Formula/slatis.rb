# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.201402"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.201402/slatis-darwin-arm64.tar.gz"
    sha256 "62896c0a8c5cf166348c5dc1d113a1a1a16cfc20d0c516fb85f55c904b1eba29"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.201402/slatis-linux-amd64.tar.gz"
      sha256 "cf924721d5165d1afc3732cc7c789468d720d82d881f9b733abc7e7c1aff9322"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.201402/slatis-linux-arm64.tar.gz"
      sha256 "70ab05da2a7bcb206140a20c2dc88cae4be5127efdd48a6f164550d333f02987"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
