# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.002231"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.002231/slatis-darwin-arm64.tar.gz"
    sha256 "d6d80ac2ae0ce9f290c05c19d5b96884f5bc378b43a5ee476f8493aea7a421d3"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.002231/slatis-linux-amd64.tar.gz"
      sha256 "e792b3311bbdaa9252e152a252fdbe943088d2b2dcf0ad02446717d6024d6f33"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.002231/slatis-linux-arm64.tar.gz"
      sha256 "950f86acff13bd2a60376c252988eb248ea6aa79174d4e169c1b596b56996e4b"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
