# frozen_string_literal: true

cask "claviger" do
  version "1.0.2"
  sha256 "3eadfe050c1a5e39a948eeaa19ae9120c167feb051c01442a1da380130ce430b"

  url "https://github.com/xiaolai/claviger/releases/download/v#{version}/Claviger-#{version}.dmg"
  name "Claviger"
  desc "Native, cross-platform Bitwarden-compatible password and passkey manager"
  homepage "https://claviger.pro/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Claviger.app"

  uninstall quit: "pro.claviger.macos"

  zap trash: [
    "~/Library/Application Support/Claviger",
    "~/Library/Caches/pro.claviger.macos",
    "~/Library/Preferences/pro.claviger.macos.plist",
  ]
end
