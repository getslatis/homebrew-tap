# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.19.141512"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.19.141512/slatis-darwin-arm64.tar.gz"
    sha256 "91b7bae02e07eb293c11ce188ef92adde26e74d8bbbd4b380e4cbf60d1e6c7d4"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.19.141512/slatis-linux-amd64.tar.gz"
      sha256 "3407c04ac12f12da133476d2b3845965b282f0fb15303239cd7b169c615a4fb3"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.19.141512/slatis-linux-arm64.tar.gz"
      sha256 "3c3b112dcad2462b6903a26bcd0932e3e8bcb2644796f9051a908df2c1375168"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
