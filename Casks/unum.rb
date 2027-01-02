cask "unum" do
  version "0.1.49"
  sha256 "b2cbbf70dca0f157e717708069de518dcf75f0ca334716a1a2fa370355d4efa4"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.49/unum-0.1.49-darwin-arm64.dmg"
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
