# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.16.213626"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.16.213626/slatis-darwin-arm64.tar.gz"
    sha256 "0128e98c076316b32b87ef27b806604cde64e9d4f3901ed784f0eb929092da83"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.16.213626/slatis-linux-amd64.tar.gz"
      sha256 "145810f7665623cd833ca558c6a6bb32665d89ec8a02780e9c4304d840a1b0ca"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.16.213626/slatis-linux-arm64.tar.gz"
      sha256 "e23b3d43528bcf21198d272a712bdee3d8c99690ba8609da145b55fe75fae1df"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
