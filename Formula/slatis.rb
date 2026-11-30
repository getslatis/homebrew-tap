# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.11.30.155511"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.11.30.155511/slatis-darwin-arm64.tar.gz"
    sha256 "bcb9ea7f0c800447b575db55a0b16cef6f75aeb32bf08314b75df00078e822d8"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.11.30.155511/slatis-linux-amd64.tar.gz"
      sha256 "5010476a2d933e31b0e9d86ac398f8868aa54a85525fba575fdd7016fcaaa77d"
    end
    on_arm do
      url "https://slatis.com/download/2026.11.30.155511/slatis-linux-arm64.tar.gz"
      sha256 "0fd100f510239bca4c6a254cafeb29d2270d4e23aefbb111f7a8f32ccd926b9c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
