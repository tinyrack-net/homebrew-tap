class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.35"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.35/unum-0.1.35-linux-amd64.AppImage", using: :nounzip
    sha256 "642abf07fa72c0eba5ef9a841037ba60b6c814f91d8497ea139866858a7c48e2"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.35/unum-0.1.35-linux-arm64.AppImage", using: :nounzip
    sha256 "b30a1259904a6409fab339c2ef15941a777fdfc07c165797e6e8cd7d924ad232"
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
