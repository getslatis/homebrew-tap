# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.21.011055"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.21.011055/slatis-darwin-arm64.tar.gz"
    sha256 "dbf4aa7581a2922e31872903bb0b45db9c847cc374b05562fd341aaffa2413ea"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.21.011055/slatis-linux-amd64.tar.gz"
      sha256 "8ae98df791f8bb601f75b25f48adebf57cd6ed497deed7ecb6d5f82041620e8c"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.21.011055/slatis-linux-arm64.tar.gz"
      sha256 "d6be93cd7df321fdc6fe5a1d39e3741a2eb9e72298037c0f9b824708442107d6"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
