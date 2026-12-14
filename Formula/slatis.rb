# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.14.003728"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.14.003728/slatis-darwin-arm64.tar.gz"
    sha256 "73d346704aaa8614a60adc2db9bfc42a362b04bd5a6732cdebe43c41c0492922"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.14.003728/slatis-linux-amd64.tar.gz"
      sha256 "ba4ef0821bc7e231308dfcc65e044cb67537c4cb25b687a2b4abbf61565e6ba8"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.14.003728/slatis-linux-arm64.tar.gz"
      sha256 "a48ec461cf188089907d4f87e6fb28e7cb72706e6e9a4c53ad4dca1b17e6a5c2"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
