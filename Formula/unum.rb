class Unum < Formula
  desc "Personal AI assistant with an optional local execution environment"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.49"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.49/unum-0.1.49-linux-amd64.AppImage", using: :nounzip
    sha256 "aab94545dfc01697f86afb5affe835e18b0e2a6cbb6854b259593388531d1fa0"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.49/unum-0.1.49-linux-arm64.AppImage", using: :nounzip
    sha256 "a6ba279bf6e60f835abefae2242999bd568fe5a0803023f9c4040c4e8749d879"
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
    assert_path_exists bin/"unum"
    system libexec/"envd", "--version"
  end
end
