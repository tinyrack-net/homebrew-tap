cask "unum" do
  version "0.1.40"
  sha256 "27a9ccbe2406d48a6a7391146a904c03b1a3b4e3df5ad819a41f1527fc5ab4d1"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.40/unum-0.1.40-darwin-arm64.dmg"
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
