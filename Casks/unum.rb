cask "unum" do
  version "0.1.2"
  sha256 "680e8b04ba8d1a06f779d9dad139f74edd0ca361df059ff904260baebaf0ce32"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.2/unum-0.1.2-darwin-arm64.dmg"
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
