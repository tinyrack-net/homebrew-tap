cask "unum" do
  version "0.1.24"
  sha256 "58e6111c9b217c38298d30b09781d88299de536154ca30c46c2b768da060797d"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.24/unum-0.1.24-darwin-arm64.dmg"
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
