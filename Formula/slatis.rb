# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.5.194026"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.5.194026/slatis-darwin-arm64.tar.gz"
    sha256 "8e325f262f88443c30def5f587e8d4021e50a017ea8905a63341c4009cf76459"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.5.194026/slatis-linux-amd64.tar.gz"
      sha256 "86bb1fe778ec2b5c768dd9ab6b5890b27673772c3a21c1e45762212e5f8b38f1"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.5.194026/slatis-linux-arm64.tar.gz"
      sha256 "352135cac16cee49521be7a9c680b770df61575952a19d5e77a29929565366b4"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
