# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.21.004659"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.21.004659/slatis-darwin-arm64.tar.gz"
    sha256 "b5942cf08c6ff6d4246663dddb57f6533d7cfcad2834911d4eea9731614052ae"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.21.004659/slatis-linux-amd64.tar.gz"
      sha256 "5942b0ef3832c261b60d34e8aed5ea61343863ed420c36b240d8ca2c5c733aff"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.21.004659/slatis-linux-arm64.tar.gz"
      sha256 "dd57e1586cb6f7f94d46bb757e1b8a0f2e7e3cf47ed6dd2b33567f325c83e1ef"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
