# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.1.002115"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.1.002115/slatis-darwin-arm64.tar.gz"
    sha256 "48c7ab678a3a07af78faf3f6d95aecd9401b2813420ed4d26192bdb02da4a374"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.1.002115/slatis-linux-amd64.tar.gz"
      sha256 "9568bb8caa34b617929631550d6e48ff851220958caddbdb8a41a3253d41b4e6"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.1.002115/slatis-linux-arm64.tar.gz"
      sha256 "4d2ca088ee27012d1d28ec4eed46cc482587f10f1b82b1e2ef968037524f27a6"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
