# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.25.083023"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.25.083023/slatis-darwin-arm64.tar.gz"
    sha256 "3c9aba1c1dbeb1d60f1c462af4d6eebfbe95113867a84400ee29c5609298ff79"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.25.083023/slatis-linux-amd64.tar.gz"
      sha256 "a58b12f54dafbc2bab4a7415fe680e2b240bc69ee0da84a6c3a42b1faa1de72a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.25.083023/slatis-linux-arm64.tar.gz"
      sha256 "362f9b5becbe8fbcd59902a06883de47c6e9329d67f5b1b4c940a10da440f295"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
