# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.11.203116"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.11.203116/slatis-darwin-arm64.tar.gz"
    sha256 "c486752be7b7b8d9e22e79fc6707a0d5d511fad61407d1bddb6fd5f7b616cf0f"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.11.203116/slatis-linux-amd64.tar.gz"
      sha256 "749867630b6fe7c4c83fd8de6d983d0c551e105611fc47a452167c40b28c04de"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.11.203116/slatis-linux-arm64.tar.gz"
      sha256 "bbaeca08becb1bcc525054122bbea7667ec851ccab2134c22b49c58a3b945e0c"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
