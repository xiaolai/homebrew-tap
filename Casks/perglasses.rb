# frozen_string_literal: true

cask "perglasses" do
  version "0.2.1"
  sha256 "a3cd230e750eea1e5ab0c18a35fbf2c60c88c651e37746a4b4ab82c300737b7b"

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
