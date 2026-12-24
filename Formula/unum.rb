class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.21"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.21/unum-0.1.21-linux-amd64.AppImage", using: :nounzip
    sha256 "5b5f1f1ce93b1648ade865466af47aaa6cc020fbc8f5ebe2e670db69c6b6ffe3"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.21/unum-0.1.21-linux-arm64.AppImage", using: :nounzip
    sha256 "1bf9d9938ad71016d1082ccf6e7ce523f2d2db781191320855d6aaa4f2aa39bf"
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
