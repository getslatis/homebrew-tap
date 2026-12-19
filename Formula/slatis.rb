# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.162349"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.162349/slatis-darwin-arm64.tar.gz"
    sha256 "e7ada45843fa4a0016734d0d4c479b3aa03e265921015f402266da281e640a6d"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.162349/slatis-linux-amd64.tar.gz"
      sha256 "a289a551bb5d2b806cccd15d35a9c6e755cf22a4a647d1f62a2dd5c37756a7d5"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.162349/slatis-linux-arm64.tar.gz"
      sha256 "cb816c9907d2eb9b5b60016e0e05a0c7a75eb687ef21d685787ccdd4508055cf"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
