# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.001449"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.001449/slatis-darwin-arm64.tar.gz"
    sha256 "40a03414b5ea47baae0c7a73331368b8ff23d4bdf174f5656209c3940b348740"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.001449/slatis-linux-amd64.tar.gz"
      sha256 "25dc8538227c3415225cbb291c28a2946b80967064920b7cf5b7fd83edb9a195"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.001449/slatis-linux-arm64.tar.gz"
      sha256 "afde31fa48375f340385e44a14238bf7874bec58b3bf01eef03a6b666c3150ad"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
