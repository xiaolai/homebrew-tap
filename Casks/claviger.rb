# frozen_string_literal: true

cask "claviger" do
  version "1.0.9"
  sha256 "7a81c6e96ed8134fbd5dcdce75b479bbcba160be09e756c852156c17e76164ec"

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
