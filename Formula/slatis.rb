# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.31.173700"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.31.173700/slatis-darwin-arm64.tar.gz"
    sha256 "8406a1813fe9fd3665eeee5fe5333d34a5c4f3c62fc7acfef625c941b0235a2b"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.31.173700/slatis-linux-amd64.tar.gz"
      sha256 "211b8d867ad3a30cdf67cbafb5e2066e94e9d856aea61ba3a602bef0e8f0a2cb"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.31.173700/slatis-linux-arm64.tar.gz"
      sha256 "d69123e1fff0b8ec0252069612124b4f0bb455c63d1b10b6f9e9504e8327252a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
