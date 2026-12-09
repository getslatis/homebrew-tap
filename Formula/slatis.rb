# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.9.202153"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.9.202153/slatis-darwin-arm64.tar.gz"
    sha256 "32e0597edc7a884e25b063eb9aa85e99f5dfc13df9c7262e28ff966ea675e3b9"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.9.202153/slatis-linux-amd64.tar.gz"
      sha256 "1b63eaca34c85dd8ff0e06187d8d234d5a4cab9fb5a66e542e12c99777f51f5f"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.9.202153/slatis-linux-arm64.tar.gz"
      sha256 "ba8a5d9e5285e564a802085d14ed65c26732b0658e83a1804faf76e8cedc164c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
