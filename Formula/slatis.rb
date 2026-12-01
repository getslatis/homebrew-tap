# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.1.204540"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.1.204540/slatis-darwin-arm64.tar.gz"
    sha256 "c1e4edd184fb18c91ba098933955aa49e73d7b54a5fc1e5c5853880ab925aee5"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.1.204540/slatis-linux-amd64.tar.gz"
      sha256 "f6ced5ab910d0f6de2e9242fc0acd831949cc2ed1d26c3789fbbd5f7a24c9571"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.1.204540/slatis-linux-arm64.tar.gz"
      sha256 "687b9e5fe385f5b130b842d41fcd0b17c6c568772ef595c748711e861435e312"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
