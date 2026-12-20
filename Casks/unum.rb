cask "unum" do
  version "0.1.8"
  sha256 "bf8a32bf8e757757aae41192caaab0e9e1927ce28c1543c5f72e54fba9050d4a"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.8/unum-0.1.8-darwin-arm64.dmg"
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
