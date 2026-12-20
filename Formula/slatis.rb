# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.20.195143"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.20.195143/slatis-darwin-arm64.tar.gz"
    sha256 "22ed0539519fb3b46fda9a509a28910a030c16d9c1fbd2c8ba42c4beb3ccf43f"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.20.195143/slatis-linux-amd64.tar.gz"
      sha256 "da7b2fee234d6a78b5e31bf80256c3c3822e0aa453dfbfc2a5ca38b3ed9d63a7"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.20.195143/slatis-linux-arm64.tar.gz"
      sha256 "265ee2404750c2a4c4c64a3e72e2685d3eb710bf623f3d33cf765ec4a6301bf2"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
