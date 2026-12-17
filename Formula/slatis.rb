# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.17.025159"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.17.025159/slatis-darwin-arm64.tar.gz"
    sha256 "a8c4ecd9cc89723f252da6b7a14d8f9bb0944a4b6997fb103cb06944a24c94c8"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.17.025159/slatis-linux-amd64.tar.gz"
      sha256 "6ce10f38672047bdfb109bdd0d295e86ea42f5ca741758295aab0a1fb73863bf"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.17.025159/slatis-linux-arm64.tar.gz"
      sha256 "4ca11b962c7fb5aaffd15c3dfaa2e0fca66bf0690b03d8ef36e47c5e50caa131"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
