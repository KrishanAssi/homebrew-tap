class Whatgrew < Formula
  desc "Show what grew on your Mac's disk since the last check"
  homepage "https://github.com/KrishanAssi/whatgrew"
  url "https://github.com/KrishanAssi/whatgrew/releases/download/v1.0.0/whatgrew-1.0.0-macos-universal.tar.gz"
  sha256 "3e29967dbeb481e5d9e528851b7ab044c3220f9fe47698ec6518c298f00f6d39"
  license "MIT"

  depends_on macos: :sonoma

  def install
    bin.install "whatgrew"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whatgrew --version")
    assert_match "never deletes", shell_output("#{bin}/whatgrew --help")
  end
end
