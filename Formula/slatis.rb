# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.000346"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.000346/slatis-darwin-arm64.tar.gz"
    sha256 "51b141707933f22c7313fa0c5b2b8545222c41121ab13e87c59b74c4bec0ef68"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.000346/slatis-linux-amd64.tar.gz"
      sha256 "a58a13b320470255bbfa55f1b39a164d0a7e1f24442794017eca7e2245228a4c"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.000346/slatis-linux-arm64.tar.gz"
      sha256 "567b33f6b3647ccd37f96c640ce87d71c6f2811844f611e0c590ab53c4d49899"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
