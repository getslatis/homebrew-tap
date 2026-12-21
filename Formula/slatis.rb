# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.21.012747"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.21.012747/slatis-darwin-arm64.tar.gz"
    sha256 "ad520eb2cba47372fdfe03b9ae596b9a8aaf5579eb4e514557ce9d06a0426f93"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.21.012747/slatis-linux-amd64.tar.gz"
      sha256 "133b96e78380215b5cae3f9a021a76618b4e9e367cd0cb3bb571a99e0b95f6d9"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.21.012747/slatis-linux-arm64.tar.gz"
      sha256 "91792c61f38feb2acab8a535e9b349c370970e0d7c26d20f1f6b48b31ed67399"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
