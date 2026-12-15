# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.15.003642"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.15.003642/slatis-darwin-arm64.tar.gz"
    sha256 "07fff059c1682e01f5a1ee35e9e165c5378b899c876243b54fce047608260d34"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.15.003642/slatis-linux-amd64.tar.gz"
      sha256 "c7c87ac9158e0a5add0d034d8f1ec241d47198c099f25dce96cabd54a5fae3e0"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.15.003642/slatis-linux-arm64.tar.gz"
      sha256 "b44e85da7d66c4a8756b32b3aeb6da06748fbe04bc9fa0fc7cd0a1d8d0fb32dc"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
