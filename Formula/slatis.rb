# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.30.180140"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.30.180140/slatis-darwin-arm64.tar.gz"
    sha256 "93c2c11ae2a0b778d5de50a7033a6adca5879e5b38b207c96ae8183e86694408"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.30.180140/slatis-linux-amd64.tar.gz"
      sha256 "125a66a5d17e9c8fc6813bec9e1daa7fa9af6ad04928853a8d9173c46e9d7261"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.30.180140/slatis-linux-arm64.tar.gz"
      sha256 "b1f4eb64d3fccc08d33fd99533e26a75772107c8bf93ea99d3207a046fa61bb7"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
