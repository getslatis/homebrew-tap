# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.042614"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.042614/slatis-darwin-arm64.tar.gz"
    sha256 "f109ba6b0163c254bd24e6c8fcf933341ddc3ddb253924055fbe5d2b89e5d802"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.042614/slatis-linux-amd64.tar.gz"
      sha256 "1a5f6571ab78b3a97dbabeabfdd5e8c1e4d5440a2db94f000cf1fe92be62bfb8"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.042614/slatis-linux-arm64.tar.gz"
      sha256 "1adc7cc6a0283d6cca2b6c3247dd0da4555d6d64ade32dd0bdaaac90f5418bd1"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
