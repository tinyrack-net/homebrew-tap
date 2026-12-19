class Unum < Formula
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"
  version "0.1.5"

  on_intel do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.5/unum-0.1.5-linux-amd64.AppImage", using: :nounzip
    sha256 "cae53a99e2c1799c68ba0a22e1e36ce9e2ef1f7cbacfd94c273f6f07ea2f85d5"
  end
  on_arm do
    url "https://github.com/tinyrack-net/unum/releases/download/v0.1.5/unum-0.1.5-linux-arm64.AppImage", using: :nounzip
    sha256 "7c1fd3e38f00a224fb51651f735e16fc0afa9e737bbd8db0000df5aec94d85d4"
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
