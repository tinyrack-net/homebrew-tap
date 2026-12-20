class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.10"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.10/unum-0.1.10-linux-amd64.AppImage", using: :nounzip
    sha256 "32252847a457ba98a7ea3808c2c5c97b169141547187d746e56c00fcfa1d7547"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.10/unum-0.1.10-linux-arm64.AppImage", using: :nounzip
    sha256 "b4cd1eb6f1c734cde75e0c75459a3735dc1332f1da664e74e53780b45e384c19"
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
