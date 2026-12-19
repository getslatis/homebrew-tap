# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.132648"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.132648/slatis-darwin-arm64.tar.gz"
    sha256 "ddba01da044e405e5229f2ad5105d083b72b4be35e55603bb27fbd3876bc4bb9"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.132648/slatis-linux-amd64.tar.gz"
      sha256 "2560ee7ef2a76bd311c45c60435f281c615f6283bc8c5261072348e8d84ba601"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.132648/slatis-linux-arm64.tar.gz"
      sha256 "5b373223f41bb3f06263fab0e3b64ee375e69cd348dad523fc1ec164751fd92c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
