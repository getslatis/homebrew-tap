# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.2.054326"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.2.054326/slatis-darwin-arm64.tar.gz"
    sha256 "fd126340359a86bab4d5bcf06b8b2d10d3335911371f5584e0f16eb59aaf6460"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.2.054326/slatis-linux-amd64.tar.gz"
      sha256 "df8e8995efe15a53e1f9532f1d71e30f175673bf26a3ccf7d711db6d44c4f44c"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.2.054326/slatis-linux-arm64.tar.gz"
      sha256 "e2460ca30243ebce95ac4f55dc8a63404b5247c5f713c85283c147672343ca6c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
