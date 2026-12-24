# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.034645"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.034645/slatis-darwin-arm64.tar.gz"
    sha256 "df3fd88299e0d16f7dd1105cbf16f5d8d92c3fec64ff522860b5c4928723b9e4"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.034645/slatis-linux-amd64.tar.gz"
      sha256 "701b2f9ce5cc1a2eb827e079fb0926769c73e99b35fdb9fb2c7fba7b266b1330"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.034645/slatis-linux-arm64.tar.gz"
      sha256 "c4a580c20ff952ccaa2109af311dc6f3ad691f0e54ce59d3d201f8a0974e2813"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
