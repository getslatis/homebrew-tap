# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.165605"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.165605/slatis-darwin-arm64.tar.gz"
    sha256 "cd0675552cb96de787b4517c7e3b1cb196568c0488534f499a733ad6b3935586"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.165605/slatis-linux-amd64.tar.gz"
      sha256 "6ffa9abe269b2d941bd07e762ca3b2d348b0d7fa863fc6bbbf71ceed62626fa8"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.165605/slatis-linux-arm64.tar.gz"
      sha256 "9faa0dd952d340c42868720269725fb7b66fa5a9c415154de802b74e7fea9684"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
