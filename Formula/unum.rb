class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.13"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.13/unum-0.1.13-linux-amd64.AppImage", using: :nounzip
    sha256 "6148a80220c99403eba7d12bd497c3090ae28b9e35aae4b4cec387a609360a05"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.13/unum-0.1.13-linux-arm64.AppImage", using: :nounzip
    sha256 "32a48d7aac61f82f597857fe52bb22f5d09048968727bb985d29b2faaa3f3160"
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
