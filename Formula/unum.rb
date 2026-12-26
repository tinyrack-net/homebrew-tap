class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.25"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.25/unum-0.1.25-linux-amd64.AppImage", using: :nounzip
    sha256 "b8dbe2880d0a75d68ac72172eacf48479e49668c17e44fc0bc8b5dd9c1b7e743"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.25/unum-0.1.25-linux-arm64.AppImage", using: :nounzip
    sha256 "1a037b7fdc2acf6c766b4a677e0694e61ce3af41a3a642630ebd796e97e50d0d"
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
