# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.023613"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.023613/slatis-darwin-arm64.tar.gz"
    sha256 "acfc49db9e1ee4bd3952a7fdae524a109773299222304c04c3a1e088c8d48830"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.023613/slatis-linux-amd64.tar.gz"
      sha256 "a8c544703090c43242cc7abf50a99158621562d003d790053d34bdf0c97fdaf8"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.023613/slatis-linux-arm64.tar.gz"
      sha256 "8a84f4d175c0ffe2622d2c2db8b743391a0629db9b98ced571d34e2429b0eaa1"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
