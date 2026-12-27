class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.30"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.30/unum-0.1.30-linux-amd64.AppImage", using: :nounzip
    sha256 "502846dbca4473e44a532fdd1f834fd6a2a5ecef261e9c6fd5ea6d53a833ddae"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.30/unum-0.1.30-linux-arm64.AppImage", using: :nounzip
    sha256 "d4250cabdb610aaed8038e496e9bb08b396c181dcf8a9d2963e261879721438c"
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
