cask "unum" do
  version "0.1.6"
  sha256 "389daa2006627f89eec7cef0b7d360bd845daffade118fca6957102a7ecb9625"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.6/unum-0.1.6-darwin-arm64.dmg"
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
