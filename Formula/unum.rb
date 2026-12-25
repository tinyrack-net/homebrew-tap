class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.22"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.22/unum-0.1.22-linux-amd64.AppImage", using: :nounzip
    sha256 "10a1a8ca1d52003e669ac1dced0bdaed58c155b76053451ccfd903819397c2e7"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.22/unum-0.1.22-linux-arm64.AppImage", using: :nounzip
    sha256 "52ee5e3eca246d2c3cbe367778ba5daf09c9754737613006626eda51b567a06c"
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
