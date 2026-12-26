# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.26.010655"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.26.010655/slatis-darwin-arm64.tar.gz"
    sha256 "b7e4eb66cf068ec8e2512b8145f46dfcdf5c913547d2cad90cfb80fb2f0fd8cb"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.26.010655/slatis-linux-amd64.tar.gz"
      sha256 "ac65de0de0a2c50a06944ce220472afb96645b742443c9fb09ccb3992ab73629"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.26.010655/slatis-linux-arm64.tar.gz"
      sha256 "3b0b1c08f039d020280699bd1b9aa1796d5dadf62684cba90daaf4d166147514"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
