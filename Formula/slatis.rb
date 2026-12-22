# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.233553"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.233553/slatis-darwin-arm64.tar.gz"
    sha256 "76c88c85029d2353878835409a4fa236be7b7e143bf1037e1d87a58964ab8b01"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.233553/slatis-linux-amd64.tar.gz"
      sha256 "b8698b0701dd65b319974a6b20adaf2aa452c64fb95cad59f8c24acb83740762"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.233553/slatis-linux-arm64.tar.gz"
      sha256 "af277f8d951321c4a085fce83a3c4adfa12f808c9a7fc86eaeef7057da2e13c3"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
