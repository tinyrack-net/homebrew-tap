class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.6"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.6/unum-0.1.6-linux-amd64.AppImage", using: :nounzip
    sha256 "c4dc2161cdb309a3bfaeae031f728f09c8973c454c86d5c05abc187e20b33e46"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.6/unum-0.1.6-linux-arm64.AppImage", using: :nounzip
    sha256 "f14db444beca1026d61ef13792b09d1be6b248a50a97abc44120e80ff0f0df5f"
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
