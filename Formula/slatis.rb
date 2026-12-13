# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.13.021122"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.13.021122/slatis-darwin-arm64.tar.gz"
    sha256 "92b12c53c957cde6807202836f29a292f5fe6912c7bea0689ef0a5f89208dd70"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.13.021122/slatis-linux-amd64.tar.gz"
      sha256 "d8757a304fbbaa5aefc05e07fe358a9af1c4e893a0e91ea81137756de0047d15"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.13.021122/slatis-linux-arm64.tar.gz"
      sha256 "e11f26dcbac81b1e760ee8be038ab5a43a20c4166d19584797e9f3d1425ce167"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
