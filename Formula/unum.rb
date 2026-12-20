class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.8"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.8/unum-0.1.8-linux-amd64.AppImage", using: :nounzip
    sha256 "ae86730312b2b10a893384ff634f943a7eaee430e77f45b9e8c6622c54d632d9"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.8/unum-0.1.8-linux-arm64.AppImage", using: :nounzip
    sha256 "7e6508167e4ef6957f4d9359a8164cd21391e0899315b5a7b89039db4c806514"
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
