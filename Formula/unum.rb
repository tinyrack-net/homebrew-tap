class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.41"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.41/unum-0.1.41-linux-amd64.AppImage", using: :nounzip
    sha256 "0bd074c88cd6e328c897ad0e7fb6b6893e1ff474306cf8c7a86fe810cdba2d04"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.41/unum-0.1.41-linux-arm64.AppImage", using: :nounzip
    sha256 "38511f97852c148948f1780076630655827425bb38e305024dc29c463ae4edd1"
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
