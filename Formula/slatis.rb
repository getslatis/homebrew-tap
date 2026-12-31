# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.31.004857"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.31.004857/slatis-darwin-arm64.tar.gz"
    sha256 "81f2c93d9b0dec732ee1cfa65d89d73d4196eb1036cddefc6406cbc64adeed7a"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.31.004857/slatis-linux-amd64.tar.gz"
      sha256 "89b3fa326a3b20579f100af4959b2cf4eedc86107f0f63a153e07c2aa06cc58b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.31.004857/slatis-linux-arm64.tar.gz"
      sha256 "e723b4a736314aaed23d79fb27c0bd55d75618528019b52c7c3c59e028277397"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
