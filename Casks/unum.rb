cask "unum" do
  version "0.1.17"
  sha256 "d57f592646b0c85427732b38b5c8289df995174ddf42174b8c9fec113a8fc50c"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.17/unum-0.1.17-darwin-arm64.dmg"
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
