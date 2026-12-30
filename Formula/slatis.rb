# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.30.191650"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.30.191650/slatis-darwin-arm64.tar.gz"
    sha256 "ee0484b2964a6541947a726697a2e63eb473fcc5fe6450a6ca86b369070f3c45"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.30.191650/slatis-linux-amd64.tar.gz"
      sha256 "f1e3ecb7feddc4a5c43940eb6812be3c4b99f1327efde2d36bef38f85dc9f7c4"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.30.191650/slatis-linux-arm64.tar.gz"
      sha256 "f2d4d25978c04721ff52b3bfeca1e85efdf238a9c6ce5ed40a44ad4146dc3c96"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
