# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.25.232725"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.25.232725/slatis-darwin-arm64.tar.gz"
    sha256 "cb48b2f62438d6b44ee4d9a096acfe9328ade5d1d9cc80c69e5ca7f8666ee616"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.25.232725/slatis-linux-amd64.tar.gz"
      sha256 "594e0f54784e39c2975265b1fbe88bdb0a54f8de0d55d347777a61e2f7864a69"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.25.232725/slatis-linux-arm64.tar.gz"
      sha256 "02515eb66a1189483727f165eaf3d2655497ce36665134dee6c1e3f03ca7742b"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
