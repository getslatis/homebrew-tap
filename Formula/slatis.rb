# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.30.152758"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.30.152758/slatis-darwin-arm64.tar.gz"
    sha256 "990876b99eb0adb79c4af737f80171bcbd37745fa0ca9c1400a38b17e82dfc96"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.30.152758/slatis-linux-amd64.tar.gz"
      sha256 "8cda85f3a08cf94cb4bc3baa5cc84a1fc028cab573518aa84d104a63a24ae632"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.30.152758/slatis-linux-arm64.tar.gz"
      sha256 "fbc681e1398ebf2df8bb8aec7692b279b18005d5841cab6047ddec7f300f7889"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
