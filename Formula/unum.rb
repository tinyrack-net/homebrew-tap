class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.42"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.42/unum-0.1.42-linux-amd64.AppImage", using: :nounzip
    sha256 "4b912bcf862fa65b9a8b24329a92c1f016398de5aacda39be22a1805b94338fa"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.42/unum-0.1.42-linux-arm64.AppImage", using: :nounzip
    sha256 "9c29564936265334fae4a5c5b629f956bbc0001041cc1280c03b1223429cf61c"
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
