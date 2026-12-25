cask "unum" do
  version "0.1.23"
  sha256 "59d15fb672dfb494f5d8eff19af3338e222674ac34b566424dc3db34aa472aa0"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.23/unum-0.1.23-darwin-arm64.dmg"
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
