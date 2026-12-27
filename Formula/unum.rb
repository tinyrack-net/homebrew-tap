class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.27"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.27/unum-0.1.27-linux-amd64.AppImage", using: :nounzip
    sha256 "de2c0c804c6acdf7e9a3df430247fb7cdef7af7369bf75df871d8a8bc0866641"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.27/unum-0.1.27-linux-arm64.AppImage", using: :nounzip
    sha256 "9a8e5737683a878298cc8bc6ebba92f8376e6b5a0b79f41b29d1005fdbdd9896"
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
