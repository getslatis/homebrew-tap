# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.14.002703"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.14.002703/slatis-darwin-arm64.tar.gz"
    sha256 "e32706c32f996900b5a0772e34c6e3930734f128bb77b3bb9bdf3633cd40a678"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.14.002703/slatis-linux-amd64.tar.gz"
      sha256 "6eb7344422f270880ff442b020a710b22cd5bc823bddf8fe78e159424eb2b90a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.14.002703/slatis-linux-arm64.tar.gz"
      sha256 "826a114a59ad530ee7c03fef6393ed2fce2e6646b8d86edcba95fa221f3da67d"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
