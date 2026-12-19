# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.151556"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.151556/slatis-darwin-arm64.tar.gz"
    sha256 "56e92a207f465dcea8a4be417a19b61aea0ae8b6e6342425a7133aff3ac8ddeb"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.151556/slatis-linux-amd64.tar.gz"
      sha256 "29d3e07b4a42b61809ab536c3e9d6bafbee811e53781fe3f0b82205330646ed8"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.151556/slatis-linux-arm64.tar.gz"
      sha256 "df1571acad397f7803948ed2d884710b8689cac90285a006fcbc44cf8c53266b"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
