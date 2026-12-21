cask "unum" do
  version "0.1.14"
  sha256 "f178c0b9edc5f5a07c3c675ebb341f43a5b17e87e3f23b9195d01ab6e63dc452"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.14/unum-0.1.14-darwin-arm64.dmg"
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
