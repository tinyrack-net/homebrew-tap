class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.17"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.17/unum-0.1.17-linux-amd64.AppImage", using: :nounzip
    sha256 "86c0db5ba8e9f04561b8481ebe557ea333a8d1d1a68888dfd86161f6132e9928"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.17/unum-0.1.17-linux-arm64.AppImage", using: :nounzip
    sha256 "99e24c9a422c9133668010a6797857479f3e91865a346cbd3ba01ec59ba19241"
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
