# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.182517"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.182517/slatis-darwin-arm64.tar.gz"
    sha256 "8f2bb4b6c89ab5930c485d70c723d1d6214c46dcb25891313a2cc4cd75a3a5f8"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.182517/slatis-linux-amd64.tar.gz"
      sha256 "c522b96497a81e47ffe3f12ba8b92e3c154e59757c0f5a3a84af09f5a6ed3035"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.182517/slatis-linux-arm64.tar.gz"
      sha256 "39be16d32e373dce9b0c7fd345220c7c247b480df6b9c3114aeb9dc225851f17"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
