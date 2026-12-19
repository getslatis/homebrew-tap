# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.191623"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.191623/slatis-darwin-arm64.tar.gz"
    sha256 "13ca40635bf4f32f0c45163a965e3cfff464a00a803f534a6a7844be9f39fc41"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.191623/slatis-linux-amd64.tar.gz"
      sha256 "60c2d5c0bbc5467e8c7b12d3f43f293b1ac8d50913546541067b6af7d108b127"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.191623/slatis-linux-arm64.tar.gz"
      sha256 "b700a3e0782c89a6575c02fc722bef9a3eb01376f5c91b776367d401f9cb3b9b"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
