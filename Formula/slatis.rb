# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.11.30.170045"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.11.30.170045/slatis-darwin-arm64.tar.gz"
    sha256 "e214ba03c2e0f5dbe65a98939eacf73c4280177df8fbee7eded55e0f8911e2ee"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.11.30.170045/slatis-linux-amd64.tar.gz"
      sha256 "51127ce4a5fc76242e02896716b55f58245af55a2874642ae1ad23c3e735ae25"
    end
    on_arm do
      url "https://slatis.com/download/2026.11.30.170045/slatis-linux-arm64.tar.gz"
      sha256 "d399af030a234bc21ca6dfeece2ec8a7d1ab9d5f0080a533d2e3db5c4f56d624"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
