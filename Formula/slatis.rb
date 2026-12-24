# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.021550"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.021550/slatis-darwin-arm64.tar.gz"
    sha256 "3058c987794e103516bfbcce446a7b03fe5474814ac171373660db22fef834a6"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.021550/slatis-linux-amd64.tar.gz"
      sha256 "f273dd8881816ba745746201a9dc3fd619260b9c9dbda96abfd2a886c227dff5"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.021550/slatis-linux-arm64.tar.gz"
      sha256 "73c8a95472259a73246162f184b6364f6ca647e75f71ce1cb325b2bdda468571"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
