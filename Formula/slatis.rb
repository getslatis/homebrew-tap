# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.30.194821"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.30.194821/slatis-darwin-arm64.tar.gz"
    sha256 "55dad3a5a6200b9cd43bd483f24dd0b690d34d989f94ff514c89d0c673f71c5b"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.30.194821/slatis-linux-amd64.tar.gz"
      sha256 "0085fe6874b91f1c425faa4791e3a7a701cb922a0fb1501983118626699d46d7"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.30.194821/slatis-linux-arm64.tar.gz"
      sha256 "8ce74125bcc9addff5abf62187cd0aa123e9a88bcdcb541b830f559657ee5811"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
