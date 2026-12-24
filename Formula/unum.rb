class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.20"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.20/unum-0.1.20-linux-amd64.AppImage", using: :nounzip
    sha256 "356539b67d0763a2e0ec0cb797b443e7d7e85e52bb72e9d31738c5e7452ab663"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.20/unum-0.1.20-linux-arm64.AppImage", using: :nounzip
    sha256 "0f6029be5deb6165e5d6503bfe56def378edc580f465254539b8f647409e12c7"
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
