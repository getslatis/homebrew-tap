# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.173437"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.173437/slatis-darwin-arm64.tar.gz"
    sha256 "2a3a5bb43ff4498a42ba6c70540ae424d160422a1a864648d3f6807aaeb05ad3"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.173437/slatis-linux-amd64.tar.gz"
      sha256 "f2f722142b2a9e0c3393aec1dcfcb6e3535305da3070a86eae368745e2512343"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.173437/slatis-linux-arm64.tar.gz"
      sha256 "d5655f1c3cbe9bd0c7eb61d430872e58177b1aa568c434b86a486268a740364c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
