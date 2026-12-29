class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.39"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.39/unum-0.1.39-linux-amd64.AppImage", using: :nounzip
    sha256 "b7e8f313cace8ffad5635f5f3cc29b13d0f97c39f695524055ef58deed9793ce"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.39/unum-0.1.39-linux-arm64.AppImage", using: :nounzip
    sha256 "ca398543c16026dfe5dfde06137a4795d4cc69a907e9449df7a000b7a21789ed"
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
