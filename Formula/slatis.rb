# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.5.195331"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.5.195331/slatis-darwin-arm64.tar.gz"
    sha256 "1ebeb7ac9cee37a3286e5d7b58432ae6c06cf2dc3f094c69f689ccca91325e17"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.5.195331/slatis-linux-amd64.tar.gz"
      sha256 "cdf3dbdf020dae8e3e2be82247a06a221a76ce8becf03bc5810693d1d6b9a6f2"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.5.195331/slatis-linux-arm64.tar.gz"
      sha256 "04b89b60d6c5689910eaa1c9125c1848c90eebeec9434afa54833c9b6f04d79f"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
