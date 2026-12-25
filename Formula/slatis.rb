# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.25.051604"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.25.051604/slatis-darwin-arm64.tar.gz"
    sha256 "06155243f282467309783928847aace44c1014c85172805982d301d830c06917"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.25.051604/slatis-linux-amd64.tar.gz"
      sha256 "aeb0acb6dc15f35bd25e33cbadd1a2768912b25da68e78264606f49804662ba8"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.25.051604/slatis-linux-arm64.tar.gz"
      sha256 "563ad5154beb5eb920683676c0351f96cf1cb1ebf78c37fa170376b91f1e2517"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
