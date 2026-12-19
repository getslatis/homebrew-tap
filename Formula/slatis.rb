# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.140542"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.140542/slatis-darwin-arm64.tar.gz"
    sha256 "c20db4e8b5a84dd9f4e3153a15cba8e8b754eee3602bd4757261a660800954b7"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.140542/slatis-linux-amd64.tar.gz"
      sha256 "a0d7120115eac577aa20eb770823d8e94dafc394025027c1edbfd1a500ae048a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.140542/slatis-linux-arm64.tar.gz"
      sha256 "77cbd2e7ad62ba287e2b728aaa8a8deb72156ecb52069c975cc1cf5931296b70"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
