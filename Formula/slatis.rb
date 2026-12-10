# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.10.201638"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.10.201638/slatis-darwin-arm64.tar.gz"
    sha256 "db5c389d1b17a84465f9f6fbafac9876b315f6fe20217d24b0935baf9064f12c"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.10.201638/slatis-linux-amd64.tar.gz"
      sha256 "f40a9b705303e219d5e0292d006270526af26ba39b20a9b57ecc460f298a3db9"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.10.201638/slatis-linux-arm64.tar.gz"
      sha256 "1b1706886c7c4ff930e1a92525c4cfc186e77595cd1cf3d2022aa7ec9c453f58"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
