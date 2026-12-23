# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.044353"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.044353/slatis-darwin-arm64.tar.gz"
    sha256 "c810cd80962cdceb7397b435049c7362d0e1158122011aedd9c897773e12d690"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.044353/slatis-linux-amd64.tar.gz"
      sha256 "7e20f144ae3312296e4fb0c1db7cc83058b9aba0ea6f5beef7d8d2b1b033657d"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.044353/slatis-linux-arm64.tar.gz"
      sha256 "dc7e6b52d093464c6256953adc444c77402940ee6200998e879a87b5fab686a9"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
