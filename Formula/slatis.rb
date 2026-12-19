# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.161308"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.161308/slatis-darwin-arm64.tar.gz"
    sha256 "635e11d272e6d5f2d23957aafd37c301b19993a77b52e2c596f603d869c57be6"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.161308/slatis-linux-amd64.tar.gz"
      sha256 "178e23d525bd9f43a9d53fe4a378c57c4d88d9868528e2203afbbc78a921faed"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.161308/slatis-linux-arm64.tar.gz"
      sha256 "8f9563d6fad83d995862911f70dbc5fff5955e1f028b782b452a5cec054f8561"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
