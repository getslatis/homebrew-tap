# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.30.210535"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.30.210535/slatis-darwin-arm64.tar.gz"
    sha256 "d4336a2f12cbe648566f294e5b89400a73b5b9f367d9015055daa64bc8c0eb8c"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.30.210535/slatis-linux-amd64.tar.gz"
      sha256 "943d5aa80e2e7b3669b77ffe86cb2972f66d7be89458799b88ac10b84d8d2b02"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.30.210535/slatis-linux-arm64.tar.gz"
      sha256 "1c18d1c844138d48eacdfdee96d989a073135f0f30a795d8a2f4241bf5a0cefc"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
