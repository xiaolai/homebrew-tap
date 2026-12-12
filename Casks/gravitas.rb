# frozen_string_literal: true

cask "gravitas" do
  version "0.2.2"
  sha256 "dd295b7483cd9f8e5f0b199df6550139b917a7d74679797785732a29006f3fb0"

  url "https://github.com/xiaolai/gravitas/releases/download/v#{version}/Gravitas-#{version}.dmg"
  name "Gravitas"
  desc "Local-first AI team gateway, native companion, and sidecar workspace"
  homepage "https://github.com/xiaolai/gravitas"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Gravitas.app"
  binary "#{appdir}/Gravitas.app/Contents/Helpers/gravitas"

  uninstall launchctl: [
              "com.gravitas.daemon",
              "com.lixiaolai.gravitas.daemon",
            ],
            quit:      "com.lixiaolai.gravitas.app"

  zap trash: [
    "~/Library/Application Support/Gravitas",
    "~/Library/Caches/com.lixiaolai.gravitas.app",
    "~/Library/LaunchAgents/com.gravitas.daemon.plist",
    "~/Library/LaunchAgents/com.lixiaolai.gravitas.daemon.plist",
    "~/Library/Preferences/com.lixiaolai.gravitas.app.plist",
  ]
end
