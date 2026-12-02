# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.2.044011"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.2.044011/slatis-darwin-arm64.tar.gz"
    sha256 "628bfa241e31fd696e07260d906339f54afe85ac0e6315235dcd4048dda63e1a"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.2.044011/slatis-linux-amd64.tar.gz"
      sha256 "9dea37cf25a50a77920e4a1d13a872d6df43fc37df7a4644d3b85a8301594616"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.2.044011/slatis-linux-arm64.tar.gz"
      sha256 "3dcfaf92dbbe41c0b720a888d96abf4cb7292414d2cf79d94a405a83ce8053d4"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
