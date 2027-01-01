# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.231920"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.231920/slatis-darwin-arm64.tar.gz"
    sha256 "9cfa00eccafe18500b486c5a3ddcd44c0df9b4a37f35d6e19edc254937376f6f"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.231920/slatis-linux-amd64.tar.gz"
      sha256 "cc24bb7beaccee1a8fb6825637adebb14d0762305ed58a0415901278a857c997"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.231920/slatis-linux-arm64.tar.gz"
      sha256 "ede98a941060b8b98efb79651c1f6cfd62a1a67df2dc1811a78286505c870ad4"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
