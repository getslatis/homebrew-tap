# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.202451"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.202451/slatis-darwin-arm64.tar.gz"
    sha256 "5f73404b8a8d518761bd7a6839b971a0ff0fc616d4c52d94e0fb11a9eeb5cc44"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.202451/slatis-linux-amd64.tar.gz"
      sha256 "b7146abf06a86a0a96c778d6274302d5dca4cdfac5a6d1fbb1463179bf2ad94e"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.202451/slatis-linux-arm64.tar.gz"
      sha256 "2996c3197e99dbdd61505f018ee41bdb5672b8a939d8bbb9fd5b0d143216fbed"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
