cask "unum" do
  version "0.1.47"
  sha256 "1ee3930ae8310f76afd34c30c43c9cdc02cf924c75901544e5649c3126bda994"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.47/unum-0.1.47-darwin-arm64.dmg"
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
