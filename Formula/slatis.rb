# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.10.023404"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.10.023404/slatis-darwin-arm64.tar.gz"
    sha256 "4a9eff9fdc1e1b377c0feae04bf16e83e0f7edd4aef209facb8524a3509861bd"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.10.023404/slatis-linux-amd64.tar.gz"
      sha256 "9a686f777af2004d5a6f0ab16f2b9bf0772c9135068a1964071a87cbcad060af"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.10.023404/slatis-linux-arm64.tar.gz"
      sha256 "5b23b1661b4279d0277e0a57a2413fb8107e92cf93a504980cbbba97250d9091"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
