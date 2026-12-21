# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.21.050924"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.21.050924/slatis-darwin-arm64.tar.gz"
    sha256 "05559fb8ce1d075418b745832eacac51ade88a7772afd98e2eb0a42660860618"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.21.050924/slatis-linux-amd64.tar.gz"
      sha256 "bcfe5d34bf009efd5ebca9843f91ddfe1345bf41ba9439d12083befb0893e25e"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.21.050924/slatis-linux-arm64.tar.gz"
      sha256 "aab9a616ab49ba6d1f2741a4f7112bbe0d2e9d8b6963b508feb5bbc59f886b9e"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
