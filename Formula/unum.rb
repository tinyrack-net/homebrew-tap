class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.44"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.44/unum-0.1.44-linux-amd64.AppImage", using: :nounzip
    sha256 "7e17fbcfbbe22191b559bd9aa1781abba1a052a2a33fc380b18b25543c2c4691"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.44/unum-0.1.44-linux-arm64.AppImage", using: :nounzip
    sha256 "e2e516bc242154e8043d8bc4211bffda408160958b9cde29822dbcb9205e7d96"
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
