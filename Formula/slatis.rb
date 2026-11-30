# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.11.30.223010"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.11.30.223010/slatis-darwin-arm64.tar.gz"
    sha256 "a90fac6a15bafa7519ab7e32197c1184825d4fc6923647197eedceee658ecf8a"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.11.30.223010/slatis-linux-amd64.tar.gz"
      sha256 "9ad7657dbd7ab20f5975b6e8306cf155bb975441a69d86683dfd18c6a8d234e6"
    end
    on_arm do
      url "https://slatis.com/download/2026.11.30.223010/slatis-linux-arm64.tar.gz"
      sha256 "fa9305ce6f154f971c98365ba9dcbcb74eb2afccab4a9551e5d9eb24080e83b3"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
