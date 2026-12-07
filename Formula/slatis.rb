# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.7.231151"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.7.231151/slatis-darwin-arm64.tar.gz"
    sha256 "24c6dacf69dd4bc3672097e987356e93d4888e2de6423c27a73c99e902586f04"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.7.231151/slatis-linux-amd64.tar.gz"
      sha256 "a89ec558b693cc32d978cd1a2e8e96add08893603fd79091c8be401d9ea00e9a"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.7.231151/slatis-linux-arm64.tar.gz"
      sha256 "c07150184f46d46309bf039ba3fadcc8a3d2a24feb6ea2d606258f694511f802"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
