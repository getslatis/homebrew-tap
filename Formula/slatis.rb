# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.154656"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.154656/slatis-darwin-arm64.tar.gz"
    sha256 "b24d58d173313b9881a10f3a2115bf94ea214e6f2af301a9d3e0494d4fafbf75"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.154656/slatis-linux-amd64.tar.gz"
      sha256 "420d1f697e9d63ce81c4dc94015fa61e2b1319d334ea7e7efb33b769fae250b2"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.154656/slatis-linux-arm64.tar.gz"
      sha256 "59e556f2ab66180658cb54ef92cf73d07f60c0e06db2379998f182c1bf2ef8b4"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
