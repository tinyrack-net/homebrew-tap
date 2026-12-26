cask "unum" do
  version "0.1.25"
  sha256 "1e868d68a54f1ccf65fb7d5a4296309fc10af0ec84e7f54aed338d5a0fab5878"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.25/unum-0.1.25-darwin-arm64.dmg"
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
