cask "unum" do
  version "0.1.16"
  sha256 "9433cb83a862417a90c1bdf0d87ac939acd042dbb970e565dec550221d55df6d"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.16/unum-0.1.16-darwin-arm64.dmg"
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
