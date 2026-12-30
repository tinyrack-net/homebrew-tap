class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.43"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.43/unum-0.1.43-linux-amd64.AppImage", using: :nounzip
    sha256 "a3da34fd67f0cdd35c7dfb2ef0513730bd4b777dd67b3063b62da31a315891ef"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.43/unum-0.1.43-linux-arm64.AppImage", using: :nounzip
    sha256 "f90daf9a302e9ab24fbd783b1a36f5bb9c4b9309469c26acee74faab82595388"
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
