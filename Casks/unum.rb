cask "unum" do
  version "0.1.13"
  sha256 "cd8ca934976559d57b4a466a3a88ba4cf34efdb28103be477856bedddeb6655f"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.13/unum-0.1.13-darwin-arm64.dmg"
  name "Unum"
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Unum.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-w", "net.tinyrack.unum.distribution", "homebrew", "{{appdir}}/Unum.app"]
  end
end
