# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.013650"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.013650/slatis-darwin-arm64.tar.gz"
    sha256 "ac139f557147f34c9e1ac5ec41bc54f91a2d2ad67ece19b195160195157cfd8b"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.013650/slatis-linux-amd64.tar.gz"
      sha256 "fa76f98eeec432318a98aab226b1dd615d86870bbe7a6f316ff34a528ef53d03"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.013650/slatis-linux-arm64.tar.gz"
      sha256 "a700a3b90a14f1d43ab47eba45254b627d596ea6f16408dee9634ef10b47d714"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
