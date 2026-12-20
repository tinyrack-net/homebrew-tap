class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.9"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.9/unum-0.1.9-linux-amd64.AppImage", using: :nounzip
    sha256 "a1a04ad97c6a8d3f7dceb35fd66bd4c6dece5f6044c49bec547cd99d04f64a7f"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.9/unum-0.1.9-linux-arm64.AppImage", using: :nounzip
    sha256 "4c23175ff2bd4130d2284c9dc12406a098110a741182f38a34620e909acb3478"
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
