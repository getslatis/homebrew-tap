# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.1.000440"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.1.000440/slatis-darwin-arm64.tar.gz"
    sha256 "a03db1ddd26a0afd098b2a0b3fdd7e7808155017dad809340fa698e8f6debe4a"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.1.000440/slatis-linux-amd64.tar.gz"
      sha256 "77d2fe538cb78a1a5b9896e8ca1ee57f84eb198dde203551af7f6c419fe027d4"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.1.000440/slatis-linux-arm64.tar.gz"
      sha256 "4e64ebb31825cdbcfc8c3202118d40a79312eb6cd69360f3ec7a4e4c01ecd0b1"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
