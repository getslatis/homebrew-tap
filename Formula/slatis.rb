# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.012852"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.012852/slatis-darwin-arm64.tar.gz"
    sha256 "5d139b78789b2e038b8a4d92474d45dad321a7afa8b158c71b22fc27b3021595"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.012852/slatis-linux-amd64.tar.gz"
      sha256 "d1e87138a96983db13b9bd7afca4ffc579eccfbd9baf5caa0f6a9be4023e3c2a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.012852/slatis-linux-arm64.tar.gz"
      sha256 "72a96d70f02c524a625f3610a2ec6d03646f7374a4272b6eaf3f7c0ad2ee9fd8"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
