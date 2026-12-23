# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.231719"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.231719/slatis-darwin-arm64.tar.gz"
    sha256 "79a76979d79da1af4d10142e69b6729b37b468c70923fe1459032e677ce95705"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.231719/slatis-linux-amd64.tar.gz"
      sha256 "bbd37e3f64e64cd67667cfffb06f5f36562d6d50136198a4f1aa30b6069e02fa"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.231719/slatis-linux-arm64.tar.gz"
      sha256 "3489471fddf1366567ad510d83120c1eaad985fdc967880bef7aa462697eac00"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
