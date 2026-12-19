# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.125951"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.125951/slatis-darwin-arm64.tar.gz"
    sha256 "e862f2b13320ab1f4425ef1e08543400d09c0594b94593a096a64c27e155249b"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.125951/slatis-linux-amd64.tar.gz"
      sha256 "6da0f4ad10afcbe0e11ba4f227cf4cc752da57e3c45f081fb58fe9f73bd4198b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.125951/slatis-linux-arm64.tar.gz"
      sha256 "b277f430e74e7831846e89db38c5d0e8b4c6a126acf2c7048f3d3689e2d0a2c4"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
