# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.29.223119"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.29.223119/slatis-darwin-arm64.tar.gz"
    sha256 "3e69d2af21db883f2e14e49321fd75c80c488b9477da1d194c2e2e4112865bad"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.29.223119/slatis-linux-amd64.tar.gz"
      sha256 "8b2a5eca47f2ccd42fc78499131737b9079f84edab593c67e651d386ca48f87b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.29.223119/slatis-linux-arm64.tar.gz"
      sha256 "249f4449381f2db90385bbe62a368a51adf21f322b0837e530a25e27b0b54b6a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
