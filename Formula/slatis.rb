# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.222647"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.222647/slatis-darwin-arm64.tar.gz"
    sha256 "ea354ff72eb64f981b10c4a46376863bbb06a2570baf7cd695ed9cb5f3462762"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.222647/slatis-linux-amd64.tar.gz"
      sha256 "8d6f306c7906d555b0d38adbb7521721b46724ae803d6a6482bd9ee05948b5c8"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.222647/slatis-linux-arm64.tar.gz"
      sha256 "6dc6e5f4f55d2b7a64f3638707205ca4633e289bd0bdbe4bca1f66d1d4c994f8"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
