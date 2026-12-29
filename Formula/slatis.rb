# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.29.002218"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.29.002218/slatis-darwin-arm64.tar.gz"
    sha256 "bc7def77a5a174e5bdb47112d7aa97af4d7328ba34e85461920a9f1b46e38708"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.29.002218/slatis-linux-amd64.tar.gz"
      sha256 "88d32a5f0ee4936d7c60193483acdb3b78c56fc1a6bfa0a57c46a72e8fc75343"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.29.002218/slatis-linux-arm64.tar.gz"
      sha256 "a20a5c08ab6ef12cd1f4a863a0a236c375ab7ff611e340073aa64b26034b544f"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
