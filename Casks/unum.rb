cask "unum" do
  version "0.1.11"
  sha256 "c7e4552dc613c17f5d84438dc005e8fd3350f4334a4bb41f50acf17423150620"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.11/unum-0.1.11-darwin-arm64.dmg"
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
