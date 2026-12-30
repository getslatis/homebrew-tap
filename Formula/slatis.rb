# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.30.161901"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.30.161901/slatis-darwin-arm64.tar.gz"
    sha256 "39f481ab641e1d5e4e7bb29332ad8d44d1720f98d926e0909bd55d3dc6a2fc36"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.30.161901/slatis-linux-amd64.tar.gz"
      sha256 "1ca0318b1e3c5525a5848062a176e54176b200d8c9e82c3fd53934e4b9559d64"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.30.161901/slatis-linux-arm64.tar.gz"
      sha256 "abaefc13e47652fe99da41cf9543391c74aa0d36bc1ef1b114b1b1534186c611"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
