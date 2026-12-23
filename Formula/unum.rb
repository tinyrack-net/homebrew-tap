class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.18"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.18/unum-0.1.18-linux-amd64.AppImage", using: :nounzip
    sha256 "94529cd65b6c149d04c16dd8c97279b276d78c50fd0b6ce5f8b880d502e815e1"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.18/unum-0.1.18-linux-arm64.AppImage", using: :nounzip
    sha256 "4bd56132b62a25b38ccc384cdde33e2d488cc50bdca4d3c764cf36e08795c75c"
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
