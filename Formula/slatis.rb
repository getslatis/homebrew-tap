# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.31.000055"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.31.000055/slatis-darwin-arm64.tar.gz"
    sha256 "56f4239a477c6746b47b84ffdb847b2f66321aefef798a97db102dbae7080e2d"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.31.000055/slatis-linux-amd64.tar.gz"
      sha256 "33698880a6405a07ad4af4c113961e624930fa1bbe28764fd7b729f52d74035b"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.31.000055/slatis-linux-arm64.tar.gz"
      sha256 "ac2d1d467dc69ea6a10909993fc57b9e747e7ce32118559f0be07b78f899331f"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
