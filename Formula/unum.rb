class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.11"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.11/unum-0.1.11-linux-amd64.AppImage", using: :nounzip
    sha256 "d28f451340b4c408d1e3c729f4423974045466b75881865dfe1b3513c71f01d1"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.11/unum-0.1.11-linux-arm64.AppImage", using: :nounzip
    sha256 "3dec6cf05c259eee01a835dcc3414da3047edd6f3142d0b25bd0d37bd0d6765f"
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
