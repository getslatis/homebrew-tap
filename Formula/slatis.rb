# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.31.192103"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.31.192103/slatis-darwin-arm64.tar.gz"
    sha256 "fd6985df9bfa23f6b6859f54366382692441bdf10c08189fe938a29f6d3d71d8"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.31.192103/slatis-linux-amd64.tar.gz"
      sha256 "17413fb838533ec36524f44aff67d5abe966599de06a6052c41a9f0c15160209"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.31.192103/slatis-linux-arm64.tar.gz"
      sha256 "2bf0157f56bc0bda57936549dffdf58da568bbfd2e4b406f0868245573eb0ed6"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
