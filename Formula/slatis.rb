# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.072956"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.072956/slatis-darwin-arm64.tar.gz"
    sha256 "cc1800924b3f520a8f9205919edea00f268670d30f34878cef1e66cc4f6af1a4"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.072956/slatis-linux-amd64.tar.gz"
      sha256 "9941cf9999afdaab1082114801e95628d214dde5fa7adabd48512bdcac4e3795"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.072956/slatis-linux-arm64.tar.gz"
      sha256 "fc5c9574a5e796a33344a0b418ebc249cb49417efd34bf37a914939f3b3d5df6"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
