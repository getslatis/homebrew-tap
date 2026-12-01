# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.1.020004"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.1.020004/slatis-darwin-arm64.tar.gz"
    sha256 "dfdbf0ce93430f3cca05bec296f56a420347f9e3f4d94bdefd0deceec110e964"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.1.020004/slatis-linux-amd64.tar.gz"
      sha256 "27fe194e2fed7b982cb87dcbe727bfe895b8c8e3a266bbee9231a8b8fe1e3f89"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.1.020004/slatis-linux-arm64.tar.gz"
      sha256 "90dbeb267e1619c43420257d289291c998b5b2eef750bb5162a05153fe642b8e"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
