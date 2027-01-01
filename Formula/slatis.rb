# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.221045"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.221045/slatis-darwin-arm64.tar.gz"
    sha256 "97ac7f92eb916df5dcfab3f0e1d6fe45241bb12cd30f227bc74dfa3245f4768b"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.221045/slatis-linux-amd64.tar.gz"
      sha256 "aebe050c4e70640d908ff50a916bcded2cd822024534b022c0352f1359f86d8a"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.221045/slatis-linux-arm64.tar.gz"
      sha256 "4999be5b550acb2b0943b17ac12a9b9e5e31fd74c1deb4d236e103426a04e3f9"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
