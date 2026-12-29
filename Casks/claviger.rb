# frozen_string_literal: true

cask "claviger" do
  version "1.0.10"
  sha256 "4a3f566e4f96895b59809e07434ecb904f36fb5b097e491fbb354f26c0bf28f6"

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
