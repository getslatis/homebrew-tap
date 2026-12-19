# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.145922"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.145922/slatis-darwin-arm64.tar.gz"
    sha256 "89d7efc797469b74900e049b8299d5c3c5b6688c4421f6529665b0db5cd98542"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.145922/slatis-linux-amd64.tar.gz"
      sha256 "8c5a2ca0bbe70622049bb97c7c24fc3b96b190b6d7ae080e4408cc7c7bca9e4d"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.145922/slatis-linux-arm64.tar.gz"
      sha256 "5c05c6d2b0b99dd58ce9a64155eb706e9d81070e679b5b024d1e4739f25d6d43"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
