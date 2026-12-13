# frozen_string_literal: true

cask "perglasses" do
  version "0.2.3"
  sha256 "b8b82dac51aa3fe101848a5048fb2ca46d4075d6e9c478eb733909845be9674f"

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
