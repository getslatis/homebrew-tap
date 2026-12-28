# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.28.215352"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.28.215352/slatis-darwin-arm64.tar.gz"
    sha256 "a573d8b3b35051be59e19fefdde0fe2094efa7d21d3362c1cfa4fe73c2fad317"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.28.215352/slatis-linux-amd64.tar.gz"
      sha256 "dce2e9b63b9842e9f80c4c60f0934fd08c8999b2e13d01d959262b5d747fc7a6"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.28.215352/slatis-linux-arm64.tar.gz"
      sha256 "c6528c01345ee313f00c6cb5136bc062173e15565069101486f1a6cebe661b05"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
