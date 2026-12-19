# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.220729"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.220729/slatis-darwin-arm64.tar.gz"
    sha256 "8404792f810224a074037a7d244aced38a6e4c3da72f86845611f026f872b9d5"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.220729/slatis-linux-amd64.tar.gz"
      sha256 "640c7f61cd8ea7d0ef99dbfaab7d435d58e0cdca216f82a7bff4f9475cbde935"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.220729/slatis-linux-arm64.tar.gz"
      sha256 "18892ae796e65faaa88e069e92a6036610de59b7cf4594650f68061d875e2cae"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
