class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.16"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.16/unum-0.1.16-linux-amd64.AppImage", using: :nounzip
    sha256 "7eeea9a88198762f2ab4581db78848f9ac77001c5b8a9ee3730cd1727c279d7f"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.16/unum-0.1.16-linux-arm64.AppImage", using: :nounzip
    sha256 "bf04e7eb333bd5f4a567ed5794540ac91e450de7ad99d042bac0cfccad96e8aa"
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
