class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.19"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.19/unum-0.1.19-linux-amd64.AppImage", using: :nounzip
    sha256 "b3f49b979a5adaa8c9b48bd5148577cf0e791d8a15d78a13872162643dc36c10"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.19/unum-0.1.19-linux-arm64.AppImage", using: :nounzip
    sha256 "cadee3bddd7cf3510a4dcb10c61331a842713ba65314ac68f68dab9c425d574f"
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
