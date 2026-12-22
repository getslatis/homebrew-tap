# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.020042"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.020042/slatis-darwin-arm64.tar.gz"
    sha256 "8d8b1ab53eab962ff3f8e64ce40046c9bb6a8f366eea27c3df6e694aef5df4b9"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.020042/slatis-linux-amd64.tar.gz"
      sha256 "c9b23047b82b2940f2f8cb87960e89902a08f27a56e4df143ea71916281f1c5a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.020042/slatis-linux-arm64.tar.gz"
      sha256 "50565cc8fd02444bfd4a1b30ab2b60bfb02b5921c600ad1e7f7585fe872f0470"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
