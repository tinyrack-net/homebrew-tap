class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.0"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.0/unum-0.1.0-linux-amd64.AppImage", using: :nounzip
    sha256 "f965a95984f0b871b2abec529d781e0bc04ab83283c7f5813007a2d68b749cd6"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.0/unum-0.1.0-linux-arm64.AppImage", using: :nounzip
    sha256 "8d1a1d2b92400c86dfd3c244b6592bc787cf352cd66852e720341070a4ef70f0"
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
