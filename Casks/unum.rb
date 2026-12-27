cask "unum" do
  version "0.1.27"
  sha256 "63a064593dc9c598b7210ae929115671cef173920d655b9912cd1337c28d49d5"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.27/unum-0.1.27-darwin-arm64.dmg"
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
