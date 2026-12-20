# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.20.003133"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.20.003133/slatis-darwin-arm64.tar.gz"
    sha256 "4cdf95e75e7508504b1c613b94be8bb16df1d5d9dd408fc6d470a44fa49d8e24"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.20.003133/slatis-linux-amd64.tar.gz"
      sha256 "68e70724ae1599be1788daf1f86d6c2372e2a1d0419bd7eadba75e5d825cc6f4"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.20.003133/slatis-linux-arm64.tar.gz"
      sha256 "5101322037735103057bafa978b8c3bf9ab6d787be2e473983629baa0121914c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
