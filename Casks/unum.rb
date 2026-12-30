cask "unum" do
  version "0.1.45"
  sha256 "2eebcff68e2a16c0ba013fafdcd91be6c707dcdf331dae9858fe85efaa29033e"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.45/unum-0.1.45-darwin-arm64.dmg"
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
