# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.8.213543"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.8.213543/slatis-darwin-arm64.tar.gz"
    sha256 "04fa09e25067c87a7c987359cfb40857284907d301469348d6bab0203ebdb0d8"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.8.213543/slatis-linux-amd64.tar.gz"
      sha256 "24f12c0f81fc296597efed1f8932cddaefb6550159a81aff0ec3923f6be46efc"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.8.213543/slatis-linux-arm64.tar.gz"
      sha256 "9109b43d1cd683c59059c03e6ee3932da4ae85289c2bb9134cac49deaabe51cf"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
