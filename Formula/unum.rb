class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.31"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.31/unum-0.1.31-linux-amd64.AppImage", using: :nounzip
    sha256 "027cf367b9dba29dcc1cd3424df4afd5be9811dd21a67286bdc529560f09e5fc"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.31/unum-0.1.31-linux-arm64.AppImage", using: :nounzip
    sha256 "6dcece0185117335a171bcdd3f96b6ebc5fdc54c83b62c3e10dbed8e11ce4aea"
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
