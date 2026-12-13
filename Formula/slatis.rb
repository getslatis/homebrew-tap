# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.13.012746"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.13.012746/slatis-darwin-arm64.tar.gz"
    sha256 "424e3b320f90a39de5d47ecd2225fbc7600af3a7425f6fe46f535c9b353963b8"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.13.012746/slatis-linux-amd64.tar.gz"
      sha256 "a3d30bd924d4688fdcb79a140c43cfc4887d93212c14d4ccea6bc6aa023df4b6"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.13.012746/slatis-linux-arm64.tar.gz"
      sha256 "c08f09b0a229b79bc0d359158e429b2401affc4099ef6253f17949342434face"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
