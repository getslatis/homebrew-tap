# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.25.020306"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.25.020306/slatis-darwin-arm64.tar.gz"
    sha256 "2808b8af09f5b81cfbad6a2ac77a294b038633c640f3c00cccc713b64e1b99c8"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.25.020306/slatis-linux-amd64.tar.gz"
      sha256 "8655ba44761d2f7b71e6f37b3b70e6dccb52954e4aac6aedfef9da3219bf4946"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.25.020306/slatis-linux-arm64.tar.gz"
      sha256 "da47a979158e6dd24d6fcd8beb207a6933d895319cfab2fefcb1c12c8989b0c0"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
