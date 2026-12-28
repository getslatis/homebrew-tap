# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.28.005900"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.28.005900/slatis-darwin-arm64.tar.gz"
    sha256 "e82582be6ca87327e351b3df1829f08f160264afc86d2d29e69a643ee7b774c1"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.28.005900/slatis-linux-amd64.tar.gz"
      sha256 "552c5d95604ddad715c4985e1588f43d77ee5f72ee0c66dc270458b885c5b338"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.28.005900/slatis-linux-arm64.tar.gz"
      sha256 "9c714dedee661c4c5129e6be3af7ae15e990588c1fdabe996e57641d7aa430db"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
