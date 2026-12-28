# frozen_string_literal: true

cask "perglasses" do
  version "0.5.6"
  sha256 "465c5de8c1bcd728440f1398d622dbea4b3768402e8939823dbbcc50fce1805b"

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
