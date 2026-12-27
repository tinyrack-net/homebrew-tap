cask "unum" do
  version "0.1.29"
  sha256 "d8e1522a2a400fc44be6765781452e5d8c026420a565d863342cb232cbf5b79c"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.29/unum-0.1.29-darwin-arm64.dmg"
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
