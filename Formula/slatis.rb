# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.120927"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.120927/slatis-darwin-arm64.tar.gz"
    sha256 "57422a3b13735d33157953b9ed84daa11fea4c223e79a8c1918a28772c690b17"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.120927/slatis-linux-amd64.tar.gz"
      sha256 "e5bfa467689e84a069d902cfd8b4bb549b1e2ccb23d32423eb679ae7440b0ab1"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.120927/slatis-linux-arm64.tar.gz"
      sha256 "ec7c16885074845d628073fa2ef37ecabc535e3a2c5609106cf8dacc62b1d58a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
