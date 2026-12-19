class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.7"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.7/unum-0.1.7-linux-amd64.AppImage", using: :nounzip
    sha256 "74c333214035ac5938782a2cfa50701d2765fcf4491e94d1ae840edb67442055"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.7/unum-0.1.7-linux-arm64.AppImage", using: :nounzip
    sha256 "f8ecbf5ccc0d2a074d3b009be8be3bf914d99af087e3c411a6d346ee10a72df5"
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
