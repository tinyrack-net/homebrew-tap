class Unum < Formula
  desc "Personal AI assistant with an optional local execution environment"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.48"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.48/unum-0.1.48-linux-amd64.AppImage", using: :nounzip
    sha256 "ea803b9cc5b0a2dfe12bf7361c2b4df6faabdaf4b75c8465eed747efbd0fafea"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.48/unum-0.1.48-linux-arm64.AppImage", using: :nounzip
    sha256 "56f0de48c453a88609930ffdc8078f7e43f7bcc4620396ca775e9fa425b66bca"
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
    assert_path_exists bin/"unum"
    system libexec/"envd", "--version"
  end
end
