# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.185312"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.185312/slatis-darwin-arm64.tar.gz"
    sha256 "5f158b142f50622a5eba39b2ff23e913e5377ca47ddaf3d3211f4a11d46ce533"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.185312/slatis-linux-amd64.tar.gz"
      sha256 "35adcca6969372be015763744ed109624b26e4a113200f4ddee8c188f54cfbcb"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.185312/slatis-linux-arm64.tar.gz"
      sha256 "7b7aaac051842a5b47df6d42accb6c12117ada6d24e219f6988d02759fc1de45"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
