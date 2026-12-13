# frozen_string_literal: true

cask "claviger" do
  version "1.0.1"
  sha256 "535a0b896169f0315e30b5dba92872f10073c51c256ef5ec73c3a4a5b20e90f6"

  url "https://github.com/xiaolai/claviger/releases/download/v#{version}/Claviger-#{version}.dmg",
      verified: "github.com/xiaolai/claviger/"
  name "Claviger"
  desc "Native, cross-platform Bitwarden-compatible password and passkey manager"
  homepage "https://claviger.pro/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Claviger.app"

  uninstall quit: "pro.claviger.macos"

  zap trash: [
    "~/Library/Application Support/Claviger",
    "~/Library/Caches/pro.claviger.macos",
    "~/Library/Preferences/pro.claviger.macos.plist",
  ]
end
