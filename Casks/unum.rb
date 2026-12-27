cask "unum" do
  version "0.1.26"
  sha256 "751e9fec24a1ecaa73c0832ef571efd4826490decfd634409c42e96810115fad"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.26/unum-0.1.26-darwin-arm64.dmg"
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
