# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.063910"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.063910/slatis-darwin-arm64.tar.gz"
    sha256 "203f86bea9bc60b81751c42ad1638eef593b79d99f75ac749bef9c84dda6a904"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.063910/slatis-linux-amd64.tar.gz"
      sha256 "a254f625174e0c92acb65ad4fc12bbd4d9263d7a00c483d3f4eca91002d50bd9"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.063910/slatis-linux-arm64.tar.gz"
      sha256 "45839afb04856adb1bcb508aa67b41e792fa2b73c4780c050b4a7d4911efd7d4"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
