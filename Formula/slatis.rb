# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.31.161727"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.31.161727/slatis-darwin-arm64.tar.gz"
    sha256 "48ca6717cea89d70d982de93c69b56620d26106e9c2d48169b87935de3b44480"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.31.161727/slatis-linux-amd64.tar.gz"
      sha256 "5a9109a1c5805be66569f247da3096461d1725b355fbb9604c104d0d421ecab5"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.31.161727/slatis-linux-arm64.tar.gz"
      sha256 "dca36af14cc8a65027e168d108a53609353f55cf7a51a434741efb7c66254a7c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
