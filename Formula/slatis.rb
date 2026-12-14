# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.14.001319"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.14.001319/slatis-darwin-arm64.tar.gz"
    sha256 "656a3d029b9cf1bc5a59a803c60f289681beaa09f7e735a5fc4bfc8ff995525f"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.14.001319/slatis-linux-amd64.tar.gz"
      sha256 "7366c7a1ed7378fa0d3bac9c12e021cef10ee945da0f140d651e645b9963beac"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.14.001319/slatis-linux-arm64.tar.gz"
      sha256 "dc8cdba72fbf3250ae0be1e4dd95291a11473701075d8eab65f205c1c361707e"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
