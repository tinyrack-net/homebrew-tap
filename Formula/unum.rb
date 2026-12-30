class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.40"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.40/unum-0.1.40-linux-amd64.AppImage", using: :nounzip
    sha256 "fcc88e814e9820c1d874b383da2512f926381edd448e805ae213de74d13e6b14"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.40/unum-0.1.40-linux-arm64.AppImage", using: :nounzip
    sha256 "4fac8507faa758a9e30eb9cfefe09d0cc867d0cc817a1ac090d2e61df8b98b46"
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
