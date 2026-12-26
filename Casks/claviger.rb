# frozen_string_literal: true

cask "claviger" do
  version "1.0.8"
  sha256 "5e408bc83055780c5f2d08c540a8ae21577d6a0508e53a28457f3b4ec2fcb46c"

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
