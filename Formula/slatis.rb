# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.7.210011"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.7.210011/slatis-darwin-arm64.tar.gz"
    sha256 "c5b14e95fa2a6b51e3a99f8864168ef76e85778bac01105b9da82fa938bc8c31"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.7.210011/slatis-linux-amd64.tar.gz"
      sha256 "8347c4a79511ea2f58d2a00e5dfc9f0ca2df189f1048c93f48492126b1c46702"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.7.210011/slatis-linux-arm64.tar.gz"
      sha256 "5e73eb891a6ef740d4ce6ee1928295a3fb9e612f9b5c47f63e8f9b0223f8dda5"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
