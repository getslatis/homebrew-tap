# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.10.210158"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.10.210158/slatis-darwin-arm64.tar.gz"
    sha256 "de67694ecbc526e53d2c13cd4b59aeeed6a55e175685c88895a97140095c6496"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.10.210158/slatis-linux-amd64.tar.gz"
      sha256 "72493f05e376af862bbf4370aa6b354ba2182f7354c714755a9d4855ca378a58"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.10.210158/slatis-linux-arm64.tar.gz"
      sha256 "f2a929b517286d318749976008dc29968aef264e5f21950db3a69e78060f74de"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
