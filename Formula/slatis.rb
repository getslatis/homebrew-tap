# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.134645"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.134645/slatis-darwin-arm64.tar.gz"
    sha256 "8dd097609fb5d69bdf8ba83f16897c76efa03f61a1cacc9efa5c62c1ab07cc96"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.134645/slatis-linux-amd64.tar.gz"
      sha256 "fde009ce1c58dc12adf9b79c73fe44a416a5777ade32061305936d119b7b2789"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.134645/slatis-linux-arm64.tar.gz"
      sha256 "ee6b47d1f2d6dbf87b8501c06cb24d60054d7659c60aeccab6329f786aaca90c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
