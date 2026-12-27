class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.29"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.29/unum-0.1.29-linux-amd64.AppImage", using: :nounzip
    sha256 "c104cf2e837c22d5037989a42c444adcc48cf0d069c9d20da37f82abe2e76fa4"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.29/unum-0.1.29-linux-arm64.AppImage", using: :nounzip
    sha256 "91e003f52aae8d0ec038ec49055b1e8439f847b6658f1eb0e16180d3d29c81f5"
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
