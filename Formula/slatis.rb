# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.104846"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.104846/slatis-darwin-arm64.tar.gz"
    sha256 "3a0228d104ba27f75bd1272b794a3c9b77b56051fffe64c4b7a61a63435b3897"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.104846/slatis-linux-amd64.tar.gz"
      sha256 "419a01750f5010cef5d0c5720a7a7fc7009d154c8915e03d795f065823c1ee7d"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.104846/slatis-linux-arm64.tar.gz"
      sha256 "8ecb784aa56c922f139ea4f4ea0b341c86268e82a34373b9932de6ccde6d3940"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
