# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.21.015715"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.21.015715/slatis-darwin-arm64.tar.gz"
    sha256 "f55c6c664126f2b2a2d8eeca21ca0a98c9f1978ed29cf9eb1fa5c53d960ebbfe"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.21.015715/slatis-linux-amd64.tar.gz"
      sha256 "6d63271e88e5e393aae7862d0cdbee293c7b611be6cf2dff4056345ad7b57e94"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.21.015715/slatis-linux-arm64.tar.gz"
      sha256 "95ad202a3e24717cd32df8849cd9cefd041b95d1954e16e3e29df6bb506102c9"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
