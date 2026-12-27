class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.28"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.28/unum-0.1.28-linux-amd64.AppImage", using: :nounzip
    sha256 "a534169dacbef44f7478d7da036242fad5a469ebc9b6f7702f97d1e35cef3263"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.28/unum-0.1.28-linux-arm64.AppImage", using: :nounzip
    sha256 "c8a54dcde89c7e1c175da7417863ea1c3c5fc7bb3a0d2eca6eb3d31bd184eb0d"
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
