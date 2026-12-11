# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.11.204326"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.11.204326/slatis-darwin-arm64.tar.gz"
    sha256 "393284eea039a47b49da9f3a4e9e0c3c898f25740a8ace0d0e408f2ea197a5d4"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.11.204326/slatis-linux-amd64.tar.gz"
      sha256 "511bc6801b288eeb1be287be6144ba4dd842e8390a8c64b6e437368978c5ded0"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.11.204326/slatis-linux-arm64.tar.gz"
      sha256 "632bee9e8f7107df530c98acb68751b7b09ad704eec8dc13bd404e4bdb7d5e77"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
