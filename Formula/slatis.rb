# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.14.094547"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.14.094547/slatis-darwin-arm64.tar.gz"
    sha256 "9c7e2a5c8ca6c5886afb83b30919f39a7546dc47aa1ca623d768f7a86c56cfe5"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.14.094547/slatis-linux-amd64.tar.gz"
      sha256 "82510292630af3eb8bf22bebc0131489d4da7abf761ebf5858d76f1d9e541516"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.14.094547/slatis-linux-arm64.tar.gz"
      sha256 "1132b1f1af956f6c818b228913b1da5b671e00b228a5c1e07299c9106ab67028"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
