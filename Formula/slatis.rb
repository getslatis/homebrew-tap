# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.26.052551"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.26.052551/slatis-darwin-arm64.tar.gz"
    sha256 "25ca82dd947610cae213631358c058aff2e01201839f0455ab5119f01016e74d"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.26.052551/slatis-linux-amd64.tar.gz"
      sha256 "f5dc2d46d1b985c2001e96be7356eb654f51bd955b277e328a12857ebc617877"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.26.052551/slatis-linux-arm64.tar.gz"
      sha256 "366dec5a1d17aeb178c93a8a22c0367f9db299cc4d243311238c8376ef48c035"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
