# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.5.192700"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.5.192700/slatis-darwin-arm64.tar.gz"
    sha256 "83fab4474951f2a1573ebc66faa214e5a0fe205453a02b98a407fcb823c568d9"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.5.192700/slatis-linux-amd64.tar.gz"
      sha256 "a3718a1a6193e373e180aa05deb862510235de6cfe4662f13c73a79d29167e46"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.5.192700/slatis-linux-arm64.tar.gz"
      sha256 "249537c0256c55334a40606f956bc136f1d0884400bc5f63ecc410c113a5f0d1"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
