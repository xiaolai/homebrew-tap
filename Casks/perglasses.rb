# frozen_string_literal: true

cask "perglasses" do
  version "0.2.2"
  sha256 "4929f6dfaf339fc2045f21be0266a78698339c4b07fc70dd381c0acc6ce47b33"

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
