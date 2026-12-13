# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.13.190108"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.13.190108/slatis-darwin-arm64.tar.gz"
    sha256 "9d2a59f5e11fecf7d4604f9536d90c7ac32e4c6cb41fe919f38b06d68c42f2b0"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.13.190108/slatis-linux-amd64.tar.gz"
      sha256 "160e20142028cfac47dbbc36f4085af43a312a36514c46d94d058de1c9d54aae"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.13.190108/slatis-linux-arm64.tar.gz"
      sha256 "3bff10670372d5f7b351daa7e78eceae2a6cb25eced83092eec8a58edf5eda02"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
