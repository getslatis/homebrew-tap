# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.17.015655"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.17.015655/slatis-darwin-arm64.tar.gz"
    sha256 "8f0afcfc05ae7f8866ec1d17d109e0fd82236c621804c64880cde883a94e04a5"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.17.015655/slatis-linux-amd64.tar.gz"
      sha256 "bd04c8514ed446f0706b526b96bb49f6927c6a77d76a3566d0e9208071ec0cc4"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.17.015655/slatis-linux-arm64.tar.gz"
      sha256 "0d460fed59dbf3c42797c5ea1e22e0d6cd273b48c390a69ae430ee3d0e7c4cf0"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
