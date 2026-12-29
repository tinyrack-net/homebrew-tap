class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.38"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.38/unum-0.1.38-linux-amd64.AppImage", using: :nounzip
    sha256 "a14cb533d77fb29af726c4ba39b416fc16b389f92b18f4fd294014dec54d1ea2"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.38/unum-0.1.38-linux-arm64.AppImage", using: :nounzip
    sha256 "d7701265e8db0060c1d93aec189465d804c7a37ad965d46394f46a55883d693b"
  end

  depends_on :linux

  def install
    image = Dir["*.AppImage"].fetch(0)
    chmod 0755, image
    system "./#{image}", "--appimage-extract"
    libexec.install Dir["squashfs-root/usr/*"]
    bin.install_symlink libexec/"unum"
  end

  def caveats
    "Requires a graphical session with GTK 3. Use brew upgrade to update Unum."
  end

  test do
    assert_path_exists libexec/"web/index.html"
    system libexec/"unum-server", "--version"
    system libexec/"envd", "--version"
  end
end
