class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.45"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.45/unum-0.1.45-linux-amd64.AppImage", using: :nounzip
    sha256 "f2fe738ec0e2c65fb3fab281ed20868e80af58b118df90cb3fccae01c6a8d101"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.45/unum-0.1.45-linux-arm64.AppImage", using: :nounzip
    sha256 "9a730a0eafc71ff34e5f59d93c1e4d86bd37b82dcb896d052add0992d173e6f8"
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
