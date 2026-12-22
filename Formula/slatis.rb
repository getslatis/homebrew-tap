# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.215423"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.215423/slatis-darwin-arm64.tar.gz"
    sha256 "3cca3c6f6a8e9f2b7e8280a92b80ba355b0b66b3dee4b8d0f0d6ba8253572048"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.215423/slatis-linux-amd64.tar.gz"
      sha256 "71c61cb470abf116f73095cac49d46df36826fae207e9abc63f849375e521943"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.215423/slatis-linux-arm64.tar.gz"
      sha256 "2f73d6f2e58775a58ebda37710ee8f4bd5f345ec9800aad4acfc7634800de63d"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
