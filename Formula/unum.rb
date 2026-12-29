class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.37"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.37/unum-0.1.37-linux-amd64.AppImage", using: :nounzip
    sha256 "61253e51429467048c831fae18677a99d1450cc008a571dc3269010905496855"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.37/unum-0.1.37-linux-arm64.AppImage", using: :nounzip
    sha256 "f553b3e271627e93ace1c2c735ed287061a6ee390467c5ee337e4eb8f9a9f1bf"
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
