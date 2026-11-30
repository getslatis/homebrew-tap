# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.11.30.011130"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.11.30.011130/slatis-darwin-arm64.tar.gz"
    sha256 "6e6352168dcd072dfab80cebc648ba3b9b449023d03e3bc9f59a9c8a7ac25f01"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.11.30.011130/slatis-linux-amd64.tar.gz"
      sha256 "dab4b34144199834350079f9a1d685fee650f80a779162e2ded6b0c5f7c6e91f"
    end
    on_arm do
      url "https://slatis.com/download/2026.11.30.011130/slatis-linux-arm64.tar.gz"
      sha256 "48ec584f7014c5d52012fc28d343262d6200786e29d5bbccf7705af4e14c6b48"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
