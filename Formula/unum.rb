class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.47"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.47/unum-0.1.47-linux-amd64.AppImage", using: :nounzip
    sha256 "d4d9842a5d41b4f5f74c0a15f14d17afab1df08edd0162bb2d7df12f36eb1907"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.47/unum-0.1.47-linux-arm64.AppImage", using: :nounzip
    sha256 "4d3c431f7307ba121ea4c8301875de9b27fd1e5cfec1e7aced01b09879808db4"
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
