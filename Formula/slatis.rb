# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.010402"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.010402/slatis-darwin-arm64.tar.gz"
    sha256 "28dd114db3ecfd40e98b954cf2729f7290ed96c70746ae0680a5b256a5062fda"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.010402/slatis-linux-amd64.tar.gz"
      sha256 "9f517ddebdf1fa48551def5082de6a87f82dfdccc366ddb9909f5726e4a1b4d9"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.010402/slatis-linux-arm64.tar.gz"
      sha256 "6474fce0d09889575412482d45ae5b984092da7700a58a20eb7d129af252eb06"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
