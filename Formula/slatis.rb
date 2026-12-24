# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.215741"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.215741/slatis-darwin-arm64.tar.gz"
    sha256 "3760671e94f34bdb827ca89269f6152480e630e1e841e19030f261d5fa66d9e8"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.215741/slatis-linux-amd64.tar.gz"
      sha256 "2ae8e5753609038f7f2f298614e177629980aaef7bdef0f799edeb36a36715fe"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.215741/slatis-linux-arm64.tar.gz"
      sha256 "ae0d717a5d081b7c078cf243adc59c908b87a17d92fb5d86a4daa0787d91408a"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
