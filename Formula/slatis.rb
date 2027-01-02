# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.2.011041"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.2.011041/slatis-darwin-arm64.tar.gz"
    sha256 "b5eda5b56c16d144fcaa877462a9d4933d67cacad0c4efad4d9244d524332b85"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.2.011041/slatis-linux-amd64.tar.gz"
      sha256 "f45dadfd16da4da3541ac709f42fec5024b1a0e3970e8d54c22b795d4576863e"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.2.011041/slatis-linux-arm64.tar.gz"
      sha256 "ccb4643d929b1233ace42acca3c8eabcee3bae36395a43469943f2bb9b04642b"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
