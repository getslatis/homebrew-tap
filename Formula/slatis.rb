# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.24.072050"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.24.072050/slatis-darwin-arm64.tar.gz"
    sha256 "b266bf03a064667043b6db6438f5d23c0358fc0af68ffd7be3b5db87d001bc44"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.24.072050/slatis-linux-amd64.tar.gz"
      sha256 "0d7647d827f5cb89c73872de8c8f295a43acfddb44a8e06b97222420071b11d8"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.24.072050/slatis-linux-arm64.tar.gz"
      sha256 "e604c8367af45fe5f40143b0aa8bbcc86feea2ac1604bb4e89160e46f544c366"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
