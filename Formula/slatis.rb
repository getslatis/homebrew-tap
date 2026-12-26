# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.26.030321"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.26.030321/slatis-darwin-arm64.tar.gz"
    sha256 "361444d2d14c35277e16a2ff076edb2a3262c134607e0bc3cef469f31adf7f74"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.26.030321/slatis-linux-amd64.tar.gz"
      sha256 "d731bde2bc08f34d414d13cb73e973df6ea10edf540b16adc402a7fe2afcc5e5"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.26.030321/slatis-linux-arm64.tar.gz"
      sha256 "a399058a7dbbb862777b0b6959ff7c30e4f47b045b5040ccc1515cfde3eb09e5"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
