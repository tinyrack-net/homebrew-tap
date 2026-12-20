cask "unum" do
  version "0.1.10"
  sha256 "ebe6cd53791a69d6654764e659547a4849e6b3b960b5b977287bcc8736058170"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.10/unum-0.1.10-darwin-arm64.dmg"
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
