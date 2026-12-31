# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.31.163223"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.31.163223/slatis-darwin-arm64.tar.gz"
    sha256 "f88338214100f995901960187e72fde02f5ea5f7b780ea87dcb5cfd743fbc106"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.31.163223/slatis-linux-amd64.tar.gz"
      sha256 "119d33adbdb13deacb4fafb7ec11e20d2799d7860b3cfd56b24db9d52835b8e7"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.31.163223/slatis-linux-arm64.tar.gz"
      sha256 "8540351843dd1a89eb2631bfbcae74719efe1b44ff65d94ff4b998117d980951"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
