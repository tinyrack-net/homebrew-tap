cask "unum" do
  version "0.1.50"
  sha256 "71bae54df51760607e6b143a330360a167e0fa945ad83e5229379973f2df227a"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.50/unum-0.1.50-darwin-arm64.dmg"
  name "Unum"
  desc "Personal AI assistant with an optional local execution environment"
  homepage "https://github.com/tinyrack-net/unum"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Unum.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-w", "net.tinyrack.unum.distribution", "homebrew", "{{appdir}}/Unum.app"]
  end
end
