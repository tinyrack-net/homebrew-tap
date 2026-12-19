cask "unum" do
  version "0.1.5"
  sha256 "5f497459f4561cfb17d0a2fc11b06d209ff79820cdb5fc5028e2ec4dfda55802"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.5/unum-0.1.5-darwin-arm64.dmg"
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
