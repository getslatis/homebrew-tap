# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.070821"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.070821/slatis-darwin-arm64.tar.gz"
    sha256 "a5b22ec2b90f026815c0b0b8e390ca6d903a77f7846f43112cfcf9f0cda0aa1f"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.070821/slatis-linux-amd64.tar.gz"
      sha256 "3dfce2b68b5500f9cd70015b0570b0a6f44dfaea51e8128a9542f911719a35fb"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.070821/slatis-linux-arm64.tar.gz"
      sha256 "874333fdf530192a8caade8e2871c5cf7dd9fe92baab8c24edf070a3d59e8d96"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
