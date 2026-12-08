# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.8.223659"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.8.223659/slatis-darwin-arm64.tar.gz"
    sha256 "9c11ebe3c6f6f30ecfb9b8051395ad03d23f910db40e2c24cfa2a77a099b42c3"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.8.223659/slatis-linux-amd64.tar.gz"
      sha256 "d0da3af228d6e7d2b3fe654a9c6d0d6df717a91299e8ae2a2a152237e7da20d0"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.8.223659/slatis-linux-arm64.tar.gz"
      sha256 "749b8aa7d5c45612bcca1c5b5ea91e806476bd2d7b8c6b13f2236ea3727136c5"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
