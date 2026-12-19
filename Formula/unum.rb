class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.3"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.3/unum-0.1.3-linux-amd64.AppImage", using: :nounzip
    sha256 "4c10b741adb6814c7e7a3a67c9b4013e85b2647e4868d736904eae2c8e9ba5be"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.3/unum-0.1.3-linux-arm64.AppImage", using: :nounzip
    sha256 "876eb88bcbc79e1539b23fc4b05ed2f261adde2810c1cdf743563fe2dbb3f4b9"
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
