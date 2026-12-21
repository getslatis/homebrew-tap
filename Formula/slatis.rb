# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.21.031142"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.21.031142/slatis-darwin-arm64.tar.gz"
    sha256 "77cc233d55239558919da3d6d9ef6c6d38d3c05807cd435761753915f7aa2569"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.21.031142/slatis-linux-amd64.tar.gz"
      sha256 "03833d2367f967267e71d9aa45ef1765565ba8b25916b2ca466fb34f50732f0d"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.21.031142/slatis-linux-arm64.tar.gz"
      sha256 "beb9779c516e75b11ef1248e4c30eee355e102c36131b05728c6b12a26708a0a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
