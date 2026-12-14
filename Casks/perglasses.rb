# frozen_string_literal: true

cask "perglasses" do
  version "0.5.3"
  sha256 "f2c113c77c50b13aa2c73c3e53090b02f9cb047a1774f8482e4b591ed2dec8fb"

  url "https://github.com/xiaolai/perglasses/releases/download/v#{version}/Perglasses-#{version}-macos-arm64.dmg",
      verified: "github.com/xiaolai/perglasses/"
  name "Perglasses"
  desc "Local-first multimodal search, Spotlight launcher, and safe MCP control"
  homepage "https://perglasses.com/"

  depends_on macos: :sonoma

  app "Perglasses.app"
  binary "#{appdir}/Perglasses.app/Contents/Helpers/perglasses"

  uninstall launchctl: "com.perglasses.app.control",
            quit:      "com.perglasses.app.macOS"

  zap trash: [
    "~/Library/Application Support/Perglasses",
    "~/Library/Caches/com.perglasses.app.macOS",
    "~/Library/Preferences/com.perglasses.app.macOS.plist",
  ]
end
