# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.5.194757"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.5.194757/slatis-darwin-arm64.tar.gz"
    sha256 "1c17d7a0d65b089cf767e6477b3a1d3f22c88f67a741126ffb94540accbe8029"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.5.194757/slatis-linux-amd64.tar.gz"
      sha256 "8136cc8a6d56ac66b5dedcfd7d5b2f10f61a2f50285c82a6c00260212be6903d"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.5.194757/slatis-linux-arm64.tar.gz"
      sha256 "5b0a72af04067874719c9e38b011c6be9a6f5ac517a8c5438c2af89cf36f8642"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
