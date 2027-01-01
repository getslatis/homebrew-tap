# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.183537"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.183537/slatis-darwin-arm64.tar.gz"
    sha256 "d4d3bb673f57ff0dc4bb05a02aef0678d66d2589dd4dd9466c27100523001779"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.183537/slatis-linux-amd64.tar.gz"
      sha256 "af89923d72bd4837416825fc5db031b59b4d6905b8e437ae98edc3523342dd62"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.183537/slatis-linux-arm64.tar.gz"
      sha256 "0d711a385cf645b63223a14507779645bed28218a6e9d71acfb248aed4ce3e94"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
