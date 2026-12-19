# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.192842"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.192842/slatis-darwin-arm64.tar.gz"
    sha256 "10a54e8d1816892bfa2769cf18d1c78c03299ab496552b6d440447b27eb2899c"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.192842/slatis-linux-amd64.tar.gz"
      sha256 "b3db5f56a938ad18844d3ec147666a50d965fde07c878d0c60d7406a01fcde6d"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.192842/slatis-linux-arm64.tar.gz"
      sha256 "83c12e36f32f27602cefbba1f20d4c27828c71972f55c4f28dd416a782859c10"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
