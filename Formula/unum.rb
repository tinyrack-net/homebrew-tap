class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.33"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.33/unum-0.1.33-linux-amd64.AppImage", using: :nounzip
    sha256 "10d2245e7ca2ceb3bd3d7c25d1318a3d2f3ae9ed7562870d9dcc81bfe64d3cac"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.33/unum-0.1.33-linux-arm64.AppImage", using: :nounzip
    sha256 "2a0ef6cad33cbca5f32f4e999c1832f6c10b3e08626a20488867e7e75c6021ac"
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
