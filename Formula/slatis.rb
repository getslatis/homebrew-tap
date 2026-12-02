# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.2.061135"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.2.061135/slatis-darwin-arm64.tar.gz"
    sha256 "d315a9b1d748acf3a43b0eb207bd16ce0dfa67ebbdf833ce3800bf35a76f5c42"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.2.061135/slatis-linux-amd64.tar.gz"
      sha256 "7bba94756f781731f3d7e773d0c37390c44a1fcf0bd6515cc842ca9f1a4248bb"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.2.061135/slatis-linux-arm64.tar.gz"
      sha256 "423088f985ffa5357abf692540e32df170dd146ea406a8378a1b96849029b3b7"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
