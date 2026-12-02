# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.2.042646"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.2.042646/slatis-darwin-arm64.tar.gz"
    sha256 "f40bfc9ea56ce188193cb44a708145acb158db2f7f06896b4a53bb9cbc03eabf"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.2.042646/slatis-linux-amd64.tar.gz"
      sha256 "1761ace3bb54c2fcb049f6860d231302c92e6d86cbd15372cb329ae65beb93af"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.2.042646/slatis-linux-arm64.tar.gz"
      sha256 "527bc16b0f74fe0ec41b75536d7b91a3d27f080f5653f3adbfc8ad7576f13325"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
