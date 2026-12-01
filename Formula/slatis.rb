# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.1.220627"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.1.220627/slatis-darwin-arm64.tar.gz"
    sha256 "a885494493337e8fab26c4d8046ae54f034e0465f321e66cb6292fc4e52494dd"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.1.220627/slatis-linux-amd64.tar.gz"
      sha256 "68aeaba05f56ea866c796900896b27fac7d7b47cc61a7ec0edf30aa7a6907245"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.1.220627/slatis-linux-arm64.tar.gz"
      sha256 "73f9fbf948f638b5916ad2278691da7a22c252eeec8fa1baa5147af54fdd99e0"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
