cask "unum" do
  version "0.1.48"
  sha256 "cd9fcb8b01ff25f509d47b1ece8849ca1dcea3523cc51ef6bb6199e52b0d3b94"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.48/unum-0.1.48-darwin-arm64.dmg"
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
