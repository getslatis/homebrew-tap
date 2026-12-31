# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.31.212727"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.31.212727/slatis-darwin-arm64.tar.gz"
    sha256 "9c5d911a83dd13df5c6cffe161d976f7810c854de72f1d3c6e3443981200ac04"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.31.212727/slatis-linux-amd64.tar.gz"
      sha256 "7c6cc540237a36fa95a3cff6123af765429e3d3978278123aa2fa22e115b89d5"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.31.212727/slatis-linux-arm64.tar.gz"
      sha256 "e997c20dc8d2ca6acc9034d66ef82f7523ac9d0b48895fdfcd387b98e2525e03"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
