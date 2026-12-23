# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.23.224714"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.23.224714/slatis-darwin-arm64.tar.gz"
    sha256 "32fccad1097f63ea13330ec17bc9b8cb6f0d7d611cd1719cf428e03b34913338"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.23.224714/slatis-linux-amd64.tar.gz"
      sha256 "6a3ebc3815d2404058c4f1806774a3358fbce07be8b0e134a1f126e92fc60ed4"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.23.224714/slatis-linux-arm64.tar.gz"
      sha256 "42cf0eabb66409b878ea4ab3c37a04d289a163e08d4b82a2af827a4ff82c0b55"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
