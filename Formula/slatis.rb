# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.31.194120"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.31.194120/slatis-darwin-arm64.tar.gz"
    sha256 "5110915ed3c10e8668692ef3c7afe8f6d695e5dafdc0825fedc236bd5b6eeb28"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.31.194120/slatis-linux-amd64.tar.gz"
      sha256 "1845f11fa8130655c5ff6ee6cdd526272d8aac9b67393044ad05d97d21f46673"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.31.194120/slatis-linux-arm64.tar.gz"
      sha256 "c988e4d64b269df57394322eb1cd9dc0b8bb439f6b9208c100a61817ee2a1d58"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
