class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.4"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.4/unum-0.1.4-linux-amd64.AppImage", using: :nounzip
    sha256 "3722ec170cd450a0c4fe6394abc7d4919b2f2e2fefd1e60d39eadf02e10c1d02"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.4/unum-0.1.4-linux-arm64.AppImage", using: :nounzip
    sha256 "c34436879a9681f110f70dd8ab5783e0eb59b88e7076c3b3fc81f373f6fc99c3"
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
