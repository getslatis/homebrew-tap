# Written by each deploy of Slatis; a change here is overwritten by the next.
class Slatis < Formula
  desc "CLI of Slatis, where a team directs agents to produce software"
  homepage "https://slatis.com"
  version "2027.1.2.023804"

  on_macos do
    depends_on arch: :arm64
    url "https://slatis.com/download/2027.1.2.023804/slatis-darwin-arm64.tar.gz"
    sha256 "61cdcda47c229385427c32df12fe9af87e5d1a8d287120a9edf25314ae9df1ee"
  end

  on_linux do
    on_intel do
      url "https://slatis.com/download/2027.1.2.023804/slatis-linux-amd64.tar.gz"
      sha256 "2365f485b59ccb888e2352984d033781a130ebde34a74e427280d56dae4892bb"
    end
    on_arm do
      url "https://slatis.com/download/2027.1.2.023804/slatis-linux-arm64.tar.gz"
      sha256 "dcf569c70017993c3c9c906b7b01e2926dc8470d00fdb427b28335ee1a055a34"
    end
  end

  def install
    bin.install "slatis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slatis version")
  end
end
