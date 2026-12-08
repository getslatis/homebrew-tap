# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.8.021927"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.8.021927/slatis-darwin-arm64.tar.gz"
    sha256 "d5cf79f97dd6881b9a7e61380998fb3704eec73ffb5208dddd791d38091c5c13"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.8.021927/slatis-linux-amd64.tar.gz"
      sha256 "fa00ed65a1b0046af9e72bc6ed9129e95b181328f299d03370c880fda0792fda"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.8.021927/slatis-linux-arm64.tar.gz"
      sha256 "b3e6d5180bea4f1b36b89dd29437beff06275588b10a8b070bb3a2933f36d1d9"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
