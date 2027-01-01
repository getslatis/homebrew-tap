# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.164456"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.164456/slatis-darwin-arm64.tar.gz"
    sha256 "8fe84054298c46e9b108a505e5ec2a5bee8e2a7e3f0001ea1b84b246cdbbc737"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.164456/slatis-linux-amd64.tar.gz"
      sha256 "3eac3e2943bf44b458cbe9cad4da547fbc159ac0f2ad53b53c1ea4e83e648d57"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.164456/slatis-linux-arm64.tar.gz"
      sha256 "acfe34a98e0bd274de3a3ea4a6a9ffc5857dadf374d187021f14753007ad57aa"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
