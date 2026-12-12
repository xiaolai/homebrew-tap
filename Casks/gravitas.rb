# frozen_string_literal: true

cask "gravitas" do
  version "0.2.1"
  sha256 "b3dd52e1be0b0fbeced767e0a18b89ea4f19dc9a5ed2c2ed169eaddd52f4e467"

  url "https://github.com/xiaolai/gravitas/releases/download/v#{version}/Gravitas-#{version}.dmg",
      verified: "github.com/xiaolai/gravitas/"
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
