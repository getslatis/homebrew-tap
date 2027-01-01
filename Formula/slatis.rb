# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.170748"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.170748/slatis-darwin-arm64.tar.gz"
    sha256 "977090c6e88e1a4fd97ce12cb8fa8e9f17bfa88083052326c64f82913dfa3779"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.170748/slatis-linux-amd64.tar.gz"
      sha256 "3b04a6f9e51ea8f7f4590e2a522fbe512abdb238c8b9336f57637b1805dca51d"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.170748/slatis-linux-arm64.tar.gz"
      sha256 "407de73c44f873c30579e2d1ad897f3ff629a06ddaf4e60ea0a4408ee743d1c5"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
