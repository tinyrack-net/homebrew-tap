cask "unum" do
  version "0.1.0"
  sha256 "aa63c84815f3391a90dd7871d51332cf6a614e41ef715c644c27258a8619811e"

  url "https://github.com/tinyrack-net/unum/releases/download/v0.1.0/unum-0.1.0-darwin-arm64.dmg"
  name "Unum"
  desc "Personal AI assistant with an optional local server"
  homepage "https://github.com/tinyrack-net/unum"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Unum.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-w", "net.tinyrack.unum.distribution", "homebrew", "#{appdir}/Unum.app"]
  end
end
