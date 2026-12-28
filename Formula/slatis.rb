# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.28.172026"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.28.172026/slatis-darwin-arm64.tar.gz"
    sha256 "3c5f9d039eefed54c3f28b679f135e474a0157ad0bdcd7a866a0ebcf71969361"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.28.172026/slatis-linux-amd64.tar.gz"
      sha256 "7ae74ce63bb9d6c1f46872a94db648f2ef56ea76e446eaaf167a83ec8328e561"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.28.172026/slatis-linux-arm64.tar.gz"
      sha256 "cef606a554adb01f60df260dfead8efc014f7ebfe284162b3c3d7cd99b5afcc3"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
