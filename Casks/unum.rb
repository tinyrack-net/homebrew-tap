cask "unum" do
  version "0.1.3"
  sha256 "bf3729de83bdd5d55ab80e0e72a8e81e170e98123c867bd04e2907c493a89fe0"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.3/unum-0.1.3-darwin-arm64.dmg"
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
