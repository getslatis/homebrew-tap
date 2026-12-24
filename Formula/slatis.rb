# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.133723"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.133723/slatis-darwin-arm64.tar.gz"
    sha256 "ce725bfd0ced0323a0314dce1de02afbab729aefc47e86068edcf015ff81dace"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.133723/slatis-linux-amd64.tar.gz"
      sha256 "5ebf6f4a64060ab6796c3a8c753f2bb18097db38ea2e39bd287d92a56ed71b30"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.133723/slatis-linux-arm64.tar.gz"
      sha256 "11816d5e32ac68ca676b70537646f03e0c86dc3b0c1b4d60fddf1aebac671ff5"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
