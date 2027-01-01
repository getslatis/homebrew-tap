# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.025610"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.025610/slatis-darwin-arm64.tar.gz"
    sha256 "0f491fe70804ca66cf1ead4ddfd08860848ccfaae0288cf4239033cec899f64b"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.025610/slatis-linux-amd64.tar.gz"
      sha256 "b235fb161ec5d5d33674aa7b889226d2ae9d4ee9b7a1b733394ceef840ba6fdd"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.025610/slatis-linux-arm64.tar.gz"
      sha256 "e8ea60baf2bb15deb41506534e6e4e313f4bdfd6481f016d93f3627b5cd3b58c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
