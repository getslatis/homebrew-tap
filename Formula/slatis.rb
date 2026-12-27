# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.27.190008"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.27.190008/slatis-darwin-arm64.tar.gz"
    sha256 "631c49c08b5539105f8337810316f71028721aa92840c34947fb781aca1257d5"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.27.190008/slatis-linux-amd64.tar.gz"
      sha256 "ab01523334167c4c0f1a613854b1a8b4487b47412d6a92a1340d87b523b46022"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.27.190008/slatis-linux-arm64.tar.gz"
      sha256 "66ab25b6f6815a2b001e10a191dce1955280d84cbb3970e7df27464421569dd0"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
