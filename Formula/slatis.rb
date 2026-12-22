# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2026.12.22.210337"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2026.12.22.210337/slatis-darwin-arm64.tar.gz"
    sha256 "6d66592138ab8186626ea484f4864c3a89c5968c214c97579b3de60c9c7c151a"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2026.12.22.210337/slatis-linux-amd64.tar.gz"
      sha256 "24b61068abd5156d51bab676a8f243f96b575584693a2651d68ce40d87312b08"
    end
    on_arm do
      url "https://slatis.com/download/2026.12.22.210337/slatis-linux-arm64.tar.gz"
      sha256 "5d510b61379be84cf6dc1158fd82e8306ec0e80b391805b1090ad32c50cae121"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
