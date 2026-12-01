# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.1.010755"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.1.010755/slatis-darwin-arm64.tar.gz"
    sha256 "dbd3f49cfc1bef4100083722194ea7d773ebd207db277bcedaea63d843a370ee"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.1.010755/slatis-linux-amd64.tar.gz"
      sha256 "de3da8d9c0d650546641df9def3bb284936931abc19e946c9598b4f3a2243e5e"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.1.010755/slatis-linux-arm64.tar.gz"
      sha256 "6a5e36f781b008b7c0e755753d5856d0604e0446ab0a23589aa320cbe470bb5c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
