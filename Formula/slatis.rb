# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.13.021902"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.13.021902/slatis-darwin-arm64.tar.gz"
    sha256 "950bbe0bcf8652af9b8c67a8ac86859b3928afd97c95bedcb954b1c86fa142b6"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.13.021902/slatis-linux-amd64.tar.gz"
      sha256 "ba208c65b8a5b4d460c45d879d024e06d0380ff81ad305732b0efee48b4728b2"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.13.021902/slatis-linux-arm64.tar.gz"
      sha256 "9349ddc71a75c7ab965017af8386ba2192394d7363ed4314610c500fb839d416"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
