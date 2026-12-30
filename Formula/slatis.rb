# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.30.141557"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.30.141557/slatis-darwin-arm64.tar.gz"
    sha256 "a6b731ff0476bfc94839ba1d0715dd425e2ab8f9a23699f24b943f11bb135020"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.30.141557/slatis-linux-amd64.tar.gz"
      sha256 "b165636d6450e48f34ae7ef8e32ce3f00a732fb006e833e14f5fcfb1d531388d"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.30.141557/slatis-linux-arm64.tar.gz"
      sha256 "e0d19a24b159007ce017b1848c6fee0ecfdc981e0b239b5148c76d4135ff8a66"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
