# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.21.014628"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.21.014628/slatis-darwin-arm64.tar.gz"
    sha256 "e010fc2ca9c6bda338c0e14841e402f86123cbb7bafb1111762757119abb5df5"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.21.014628/slatis-linux-amd64.tar.gz"
      sha256 "24d74b94402bcd8abc40c7b1b2d05537d7dd135106e08771f5298e881f2a876a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.21.014628/slatis-linux-arm64.tar.gz"
      sha256 "cd9c26c500f9a5fadc57e93c51a4f1e0a6f20a8c4544c7910a8ce128a57ea6a6"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
