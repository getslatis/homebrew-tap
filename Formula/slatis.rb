# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.081344"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.081344/slatis-darwin-arm64.tar.gz"
    sha256 "f2c7d8da98aafe00c6b0e357f409185d1dbc588142edabf51ab3d33af7b09d62"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.081344/slatis-linux-amd64.tar.gz"
      sha256 "5bf7343e03593b90b9370d03ccbe763625c1bb28bd1985d70328dd1073bc93f6"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.081344/slatis-linux-arm64.tar.gz"
      sha256 "6212a9d6b11f72f876245483fe981a518dcb3e38e1fb91df56238a40af741a63"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
