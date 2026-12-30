# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.30.220248"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.30.220248/slatis-darwin-arm64.tar.gz"
    sha256 "aa23114d6f7ca24f28a0952a728d1738631e9d244d5a19151179ae0807c52c23"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.30.220248/slatis-linux-amd64.tar.gz"
      sha256 "fdca9cc79c943e48da4c5ba65aaf52303448e86f47d85b40c70b580363555087"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.30.220248/slatis-linux-arm64.tar.gz"
      sha256 "ccbe9e6b9866a063166ca9a2a1bbcbd80b84e7e3d4664b8dd1f93b299878e7c7"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
