cask "unum" do
  version "0.1.7"
  sha256 "2b252a4635ca831936960e6cb28dda49f0c59281ca9a465ce96e024bcd65ad67"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.7/unum-0.1.7-darwin-arm64.dmg"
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
