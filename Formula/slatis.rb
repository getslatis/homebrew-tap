# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.144947"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.144947/slatis-darwin-arm64.tar.gz"
    sha256 "89ac79cf0488e360139e4ed2bde2c1ea11935f6c4e35d4a6e97b03d653929423"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.144947/slatis-linux-amd64.tar.gz"
      sha256 "73f59dad3523fcdfd033943abd24fa085092c6f38901f55882715ee8f818c2da"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.144947/slatis-linux-arm64.tar.gz"
      sha256 "b52dff7cf181914896f6d0f4ac277e341b664a0c1b0cca8f24b1dcaf88611f01"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
