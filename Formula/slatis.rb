# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.27.231052"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.27.231052/slatis-darwin-arm64.tar.gz"
    sha256 "12498f8da41c0867fcc14192b55f5a9a0d8d70f7a6c4b3e99c61e50ea0965270"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.27.231052/slatis-linux-amd64.tar.gz"
      sha256 "abfd63fc06689f3146dcac43287abdc6a2a9e692e0a6492bbfee4c69f0f26952"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.27.231052/slatis-linux-arm64.tar.gz"
      sha256 "6adcfd7bf023911d4cf67c5cabbc68bc4d1d5939c984456770e42acd803b5594"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
