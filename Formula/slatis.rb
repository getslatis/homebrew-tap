# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.223614"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.223614/slatis-darwin-arm64.tar.gz"
    sha256 "350efe83f3d9846f51412bb55369b04707b0e4937d8671d323b7fb95e0de60f2"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.223614/slatis-linux-amd64.tar.gz"
      sha256 "3a2c72d99ada904f1cdcab955ad8b88912f8a2aa5b156e1fe60cda83690487de"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.223614/slatis-linux-arm64.tar.gz"
      sha256 "9a2a6875ebb09a5868399c009f81843d7198baf1bfba2c40aab5ba67025b571a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
