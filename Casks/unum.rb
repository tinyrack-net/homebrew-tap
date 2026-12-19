cask "unum" do
  version "0.1.4"
  sha256 "8426274cc7b1d3d3e74f8d0bd40cc9a9b82332e2b83254cc5c6aea3333cce49b"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.4/unum-0.1.4-darwin-arm64.dmg"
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
