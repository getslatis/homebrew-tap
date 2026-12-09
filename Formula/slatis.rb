# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.9.195631"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.9.195631/slatis-darwin-arm64.tar.gz"
    sha256 "eb31c0c88fb2979992896be9f9d868dea24d9487dc9990785b1b9ae22d721773"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.9.195631/slatis-linux-amd64.tar.gz"
      sha256 "1fde150f34dda6119fdd4f1a5f878a2298fb9cadd02cea5f7255a4affe53aa9a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.9.195631/slatis-linux-arm64.tar.gz"
      sha256 "ef561a72f0510efdbb6f0a7299aba66e1182f6af0d299a5291b12e2dd58ba8b5"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
