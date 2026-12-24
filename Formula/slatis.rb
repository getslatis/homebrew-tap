# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.123541"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.123541/slatis-darwin-arm64.tar.gz"
    sha256 "d2d37d5ed8cc293316ce4a0aba94a6ef01b52f2c645ce65afe9f71ce194198d6"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.123541/slatis-linux-amd64.tar.gz"
      sha256 "adf8c38cb53df00790713808b7259dce94ddf56cf9d03a411142af9eb248440b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.123541/slatis-linux-arm64.tar.gz"
      sha256 "d3b94441167cac4320ffdcab66308ec0cd7355aefafb7818e0d07f459b68951d"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
