cask "unum" do
  version "0.1.12"
  sha256 "334a899809bcd0f90d2032a2b5a8b6ed42dc3686b11576ccd8cc348c75bcb6fd"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.12/unum-0.1.12-darwin-arm64.dmg"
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
