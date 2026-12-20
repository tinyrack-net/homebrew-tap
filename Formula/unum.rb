class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.12"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.12/unum-0.1.12-linux-amd64.AppImage", using: :nounzip
    sha256 "7e1d58710cdfcf9824b42fd2ed6ccd137b1db4d2bf6e74bc082d36b69ce1dab1"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.12/unum-0.1.12-linux-arm64.AppImage", using: :nounzip
    sha256 "7107258b70ec146bbc62caabe2402230c9c8658792d82a3f915b7fb8295c6c37"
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
