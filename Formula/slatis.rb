# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.075047"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.075047/slatis-darwin-arm64.tar.gz"
    sha256 "30e19150e836ec3c424ca548250e3ba53eccc6b40714f2834cad1943e7a3a9c4"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.075047/slatis-linux-amd64.tar.gz"
      sha256 "7d494fcad26b7265f974d5606eb449a468a42724f91ef3f17042ebd0c4ec309d"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.075047/slatis-linux-arm64.tar.gz"
      sha256 "d162e463d530b2eb11e3839aa93545fb66a598545ecb4ec54f80e44c5d24d098"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
