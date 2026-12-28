# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.28.044522"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.28.044522/slatis-darwin-arm64.tar.gz"
    sha256 "1fba259a5dabb96b2343ae13affbe9a84f34db0dc3b2e375bfdea704b58c7217"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.28.044522/slatis-linux-amd64.tar.gz"
      sha256 "e488588889b80ece391b1957b61b054ec6059e980de735a4da31669fa347aaf3"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.28.044522/slatis-linux-arm64.tar.gz"
      sha256 "71470d849e6a96af2a12f13b29e669ebec965e36cc463b65edeb7704075e8025"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
