class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.1"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.1/unum-0.1.1-linux-amd64.AppImage", using: :nounzip
    sha256 "ea1f745ec2ff35bd26a54beda8e1cf1acf13adab30ecaf5dbe5bef6f82beff3b"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.1/unum-0.1.1-linux-arm64.AppImage", using: :nounzip
    sha256 "9751e585d19a09f286b49c4da9c7e017417eba02ce2f38a05cdbd7b303ba1646"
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
