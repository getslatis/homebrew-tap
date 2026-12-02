# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.2.005658"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.2.005658/slatis-darwin-arm64.tar.gz"
    sha256 "7771edaf5991e9e847bf9a4463be2820f3183e4786ba30a2dc0e4723a3879668"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.2.005658/slatis-linux-amd64.tar.gz"
      sha256 "c273b8968c7547ddb9bf737d08634419c166c94825f73bdf9338f6cec22148bd"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.2.005658/slatis-linux-arm64.tar.gz"
      sha256 "356878b3a4acdab0abe7f2c112d3e9fbd5fc3dd12ec00b6c18153527b6f5b5a3"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
