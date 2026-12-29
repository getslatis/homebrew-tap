# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.29.000202"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.29.000202/slatis-darwin-arm64.tar.gz"
    sha256 "8924d9e692cf62a8e6f522437c8e2131d47130275fad559af2f4ba9ba7fdb16c"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.29.000202/slatis-linux-amd64.tar.gz"
      sha256 "e66537cdf4e11d543c9eedc2039716d4939aa5a9cb9c0eae3cd8f9bd0cd21754"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.29.000202/slatis-linux-arm64.tar.gz"
      sha256 "1b9a99dcd6849a6a509c0a918999470d403b27341135883ff3ac563758c0c7dd"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
