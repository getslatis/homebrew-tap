# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.031655"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.031655/slatis-darwin-arm64.tar.gz"
    sha256 "55ce5c75d8100c7d81ae74ed97b93a784203093f3a6bcdc4af0c97f0d7043527"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.031655/slatis-linux-amd64.tar.gz"
      sha256 "a8d407bb8700ec01aca7ab6e6aa7487eadfb854f190029674301ab913221270a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.031655/slatis-linux-arm64.tar.gz"
      sha256 "400f612f0d7dbbbf638c7e3924b27811b55a9d249b8bdcfe625aeeb7af680fc3"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
