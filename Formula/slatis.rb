# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.2.001039"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.2.001039/slatis-darwin-arm64.tar.gz"
    sha256 "3b8b00b09959d5c0cff751fe0408b40f8d37af4c0ee046c02b84041ca5a1f056"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.2.001039/slatis-linux-amd64.tar.gz"
      sha256 "3497ed5bce2cba07d312252415694718295aab2d9258658828173e3c4c86147b"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.2.001039/slatis-linux-arm64.tar.gz"
      sha256 "07c2c067849e17036b4987ca901005e2910719071c5476c0dc5e491e9d4b75c0"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
