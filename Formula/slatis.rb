# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.5.200437"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.5.200437/slatis-darwin-arm64.tar.gz"
    sha256 "4ca91c498952f27fe394d8a09a4c6228628a9fbaf9b044af4da375001cc08b66"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.5.200437/slatis-linux-amd64.tar.gz"
      sha256 "c7c4dea9f88f10a58b454b9376db5155777dd80caf4fbfaf305dcdaa825fe5d6"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.5.200437/slatis-linux-arm64.tar.gz"
      sha256 "35623d776c1deea578f24e6273796ad4d7ece0a6e551e6b077a13c7379a18a30"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
