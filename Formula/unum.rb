class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.15"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.15/unum-0.1.15-linux-amd64.AppImage", using: :nounzip
    sha256 "ea14a652d3749b4c751131361f442d098e8312fba5cbe341baf17c8d7f171b0b"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.15/unum-0.1.15-linux-arm64.AppImage", using: :nounzip
    sha256 "c1c149e6c215d85f546fce9c255dc7f5e4d3bea14f48146ad376e634f4cce18b"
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
