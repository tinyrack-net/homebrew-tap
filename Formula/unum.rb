class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.24"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.24/unum-0.1.24-linux-amd64.AppImage", using: :nounzip
    sha256 "e1eb43518db23ecfae275e40280a463a8194a9bcbff80cdeb5f2d6d592778fe9"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.24/unum-0.1.24-linux-arm64.AppImage", using: :nounzip
    sha256 "a7841d890e20b8c6392bbbff0a56c3dfdc6224174aae13be311d301b9e2b2b78"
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
