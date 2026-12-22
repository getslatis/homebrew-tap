# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.035104"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.035104/slatis-darwin-arm64.tar.gz"
    sha256 "4022a9a7d6eecc951f0db13f0cf00c688a38c4c6336979aace26dd541189ae15"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.035104/slatis-linux-amd64.tar.gz"
      sha256 "ac9de54b4e2b1f633316cb95bd6aa34391f02b343a911b18d56cbaa39fd9cd01"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.035104/slatis-linux-arm64.tar.gz"
      sha256 "dfc89f7e6d808450c7d8643b89caf93ab681f83f51116a7241068410651f1603"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
