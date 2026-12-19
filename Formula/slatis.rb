# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.131635"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.131635/slatis-darwin-arm64.tar.gz"
    sha256 "2419722db718d9a5019ce88ead6a2c4d3154dd7ddc7b6e5e571aa933cb4769ba"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.131635/slatis-linux-amd64.tar.gz"
      sha256 "c0a0429ca036aba5fe191124487e3bc16c07b947dbbca8251e09aeedea6a48ac"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.131635/slatis-linux-arm64.tar.gz"
      sha256 "77249bacdd55bacbd8fabb02319dd8b9f217c9903f7aafcfd31e99c4628210e7"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
