# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.30.135834"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.30.135834/slatis-darwin-arm64.tar.gz"
    sha256 "897de63696f79aaea12084136b71d523da611786218e5f37a3c08213be06a742"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.30.135834/slatis-linux-amd64.tar.gz"
      sha256 "13517312adadf1d237d0a76c25b05949234b0cbd8b3a6905f474f1470485e6e1"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.30.135834/slatis-linux-arm64.tar.gz"
      sha256 "f204d143f4e5359f6f2986109654c18e4729e3e1f910e6b90901bbd4bf125b2a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
