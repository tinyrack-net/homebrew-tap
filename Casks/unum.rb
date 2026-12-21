cask "unum" do
  version "0.1.15"
  sha256 "23ccc95588e3670f53e8896566754555f7799053138a5751aee27a984c28f12d"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.15/unum-0.1.15-darwin-arm64.dmg"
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
