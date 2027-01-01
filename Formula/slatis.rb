# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.000226"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.000226/slatis-darwin-arm64.tar.gz"
    sha256 "aba182dd965b8c7e9511dbc1b20f3b3bb5d8b72d4094b527fd40682fceece687"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.000226/slatis-linux-amd64.tar.gz"
      sha256 "79b07ed28212d98433f3bb86d04f5564016075057b3be6fae0ecda9e5ddec3ae"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.000226/slatis-linux-arm64.tar.gz"
      sha256 "8337330dd308eb384204c2fe3d404e9192a1c7c3083aad24326e77b258c095eb"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
