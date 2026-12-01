# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.1.181651"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.1.181651/slatis-darwin-arm64.tar.gz"
    sha256 "de27593f71d98dac451804176da9cf3b9284ed14285a85e330016f17127a5474"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.1.181651/slatis-linux-amd64.tar.gz"
      sha256 "922b4ce26251106b0141f8b3247f6c3e75d1b47287974b98dd8fd1ea9dff0485"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.1.181651/slatis-linux-arm64.tar.gz"
      sha256 "31e3adc86cf950a7b185c1ac8828caa0931265609199b48a854fc02add5b0fbd"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
