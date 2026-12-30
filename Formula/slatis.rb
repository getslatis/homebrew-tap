# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.30.202253"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.30.202253/slatis-darwin-arm64.tar.gz"
    sha256 "baebaf6110537af0ff84c31093eaf1e4828419006df1191fd867783884d1881e"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.30.202253/slatis-linux-amd64.tar.gz"
      sha256 "8e8426060882aebc20ab8a0f7859a81066cb9487f1c44e88d014c068323c1bc2"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.30.202253/slatis-linux-arm64.tar.gz"
      sha256 "48b00172b806e9ed7de8a34f99d77d528b6987be81b81d10df23a015b510696d"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
