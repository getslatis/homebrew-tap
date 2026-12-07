# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.7.232806"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.7.232806/slatis-darwin-arm64.tar.gz"
    sha256 "d36e40dc4c83fc9e3c84e2f2a2d2d970c74fc29f135a323c8be7074b5f85b73a"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.7.232806/slatis-linux-amd64.tar.gz"
      sha256 "9632b41d55d08319d09bd40b461cdcd32fae9ed7502b40c2e6485a09ad749ec8"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.7.232806/slatis-linux-arm64.tar.gz"
      sha256 "139d9597d077323bd013116a7295673c9bb195993fa25b146f3ef2519eaa8bd7"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
