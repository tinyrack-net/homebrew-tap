class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.34"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.34/unum-0.1.34-linux-amd64.AppImage", using: :nounzip
    sha256 "49d5b2af6e3403ccac2f68dde4f063f3be175eedd4557af804221fa5c796c8b1"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.34/unum-0.1.34-linux-arm64.AppImage", using: :nounzip
    sha256 "1aa79a18456a790616b1b65f8731cbfc4649577da91d5413ed78ba2bf4678918"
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
