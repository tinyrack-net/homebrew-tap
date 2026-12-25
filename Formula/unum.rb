class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.23"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.23/unum-0.1.23-linux-amd64.AppImage", using: :nounzip
    sha256 "93c66090f4d4db74928bc53d295857ccddb519c3956694c279f72de902270a3e"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.23/unum-0.1.23-linux-arm64.AppImage", using: :nounzip
    sha256 "528d688238a008df75f06508d532b1facd817a3d2637a889d51be476e3103c17"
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
