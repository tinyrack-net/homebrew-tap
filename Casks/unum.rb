cask "unum" do
  version "0.1.1"
  sha256 "67d184c99dfb6ba29013eb7835149241b04084a06f563713d1fe9da734d1dd8f"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.1/unum-0.1.1-darwin-arm64.dmg"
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
