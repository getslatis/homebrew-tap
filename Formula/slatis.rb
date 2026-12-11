# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.11.235139"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.11.235139/slatis-darwin-arm64.tar.gz"
    sha256 "9fa488759e8656fdda42211fdb14f9034be7d13a580ec227829ffd1c0b5cbaa4"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.11.235139/slatis-linux-amd64.tar.gz"
      sha256 "2d6b89f145f48418a0b3b7d47a4b468f57071e053c73db0375ba4a94eb20c1bc"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.11.235139/slatis-linux-arm64.tar.gz"
      sha256 "5ea85cdbfa18a7950aa653ac54d1c92ba1b708b4cb786dcf4ad6cd1e99b3cd26"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
