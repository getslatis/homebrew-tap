# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.17.103903"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.17.103903/slatis-darwin-arm64.tar.gz"
    sha256 "f3dc14192b80e69f1f5f4996efd3495555cd6f13a63eaac19d5bdcfd05862956"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.17.103903/slatis-linux-amd64.tar.gz"
      sha256 "0677a4bc9068d995bc781387e58f78e249acd172407ed0c2d74cc02ba1e1e09e"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.17.103903/slatis-linux-arm64.tar.gz"
      sha256 "4f6ca8fffa9d01fb7fe74d4d0eab5775852fc64dbf2284960779b8cd6ef436a8"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
