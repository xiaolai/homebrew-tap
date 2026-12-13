# frozen_string_literal: true

cask "gravitas" do
  version "0.3.5"
  sha256 "a437fae885e6a61040e9edb1a26b5ae96b6b5570c3959064e055833a9a9c788b"

  url "https://github.com/xiaolai/gravitas-releases/releases/download/v#{version}/Gravitas-#{version}.dmg"
  name "Gravitas"
  desc "Local-first AI team gateway, native companion, and sidecar workspace"
  homepage "https://github.com/xiaolai/gravitas-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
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
