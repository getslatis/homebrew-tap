# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.181433"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.181433/slatis-darwin-arm64.tar.gz"
    sha256 "9ec72ba98d4e8709f2d4ef38b622fdd2e928a25b672910363ce79871519012b2"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.181433/slatis-linux-amd64.tar.gz"
      sha256 "e8dcaae6342f4ea6178441ba6969d0de315890c63bba225fe335444586ae284a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.181433/slatis-linux-arm64.tar.gz"
      sha256 "a54390a1b6edc6c3c53a0c9016a8f12ebc08460f235cae041b80a39e35d547ad"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
