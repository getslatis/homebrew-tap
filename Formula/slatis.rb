# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.191705"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.191705/slatis-darwin-arm64.tar.gz"
    sha256 "0573d89b1e8a4f19525e5c94f7df1b77d7d53df7b08a5a6793823e3d5989b99d"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.191705/slatis-linux-amd64.tar.gz"
      sha256 "91634ee15f2fb5897bc67d4ed4883971d48feb8283257459d5b5c9840323e379"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.191705/slatis-linux-arm64.tar.gz"
      sha256 "398812b24271ab8576ed1bd2e894c257cfeb277bc1da19f44053c69ce01a75d4"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
