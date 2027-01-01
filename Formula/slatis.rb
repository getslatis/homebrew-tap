# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.1.023014"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.1.023014/slatis-darwin-arm64.tar.gz"
    sha256 "3a73965e427fa9ffbcc2dfb5160f233d9ac63be633db36d5a89c2381ec65cf4a"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.1.023014/slatis-linux-amd64.tar.gz"
      sha256 "87fdb701af1a81615e1bd6ca4419c25e4fa3c3647e52c83063e66bd9493d50dd"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.1.023014/slatis-linux-arm64.tar.gz"
      sha256 "4692f8b2f6465c44a77a88a1b9e58bb13cc56ae0a7a9e2bf5fda3af787a05457"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
