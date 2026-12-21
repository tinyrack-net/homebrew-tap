class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.14"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.14/unum-0.1.14-linux-amd64.AppImage", using: :nounzip
    sha256 "d22600c6752cfe7806747b693d6d66d62cb73f7e9830d1c9598b54d0197a44d4"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.14/unum-0.1.14-linux-arm64.AppImage", using: :nounzip
    sha256 "fb9901772de59b4e1c85bd182593c18657b5cd58f7237494f8f980da7927c6da"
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
