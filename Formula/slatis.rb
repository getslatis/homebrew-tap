# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.11.30.164804"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.11.30.164804/slatis-darwin-arm64.tar.gz"
    sha256 "ef2d2887b25e36af35f5326abf06b6a8bc5f15a2ee6e018d384013d02fc34805"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.11.30.164804/slatis-linux-amd64.tar.gz"
      sha256 "49bfc3fd76e86fbabd2a420de62063023533eb7887a6706191697e4e5a0473ec"
    end
    on_arm do
      url "https://slatis.com/download/2026.11.30.164804/slatis-linux-arm64.tar.gz"
      sha256 "93c48b6f291c08863df654fcea1c8de7ef05f75471e99de223c4ba6f0feaa72f"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
