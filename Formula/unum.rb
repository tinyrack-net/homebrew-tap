class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.36"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.36/unum-0.1.36-linux-amd64.AppImage", using: :nounzip
    sha256 "2c9545af606766300401c03981dc1157dab17db31b3a62393ad1b393e4b46d7a"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.36/unum-0.1.36-linux-arm64.AppImage", using: :nounzip
    sha256 "4f060f9a961000dc317d29e007ad1d620f399478976d058bf621dd7b35587f3c"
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
