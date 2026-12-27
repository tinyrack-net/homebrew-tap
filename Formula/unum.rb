class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.26"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.26/unum-0.1.26-linux-amd64.AppImage", using: :nounzip
    sha256 "07866343fae02f8b949fcb55b2b30e6f2befd294e9bf28931c7f164675e9b637"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.26/unum-0.1.26-linux-arm64.AppImage", using: :nounzip
    sha256 "3c0430e36e042181119f2b345bb418f16643238fe2792dba89540ace1bb77f6e"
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
