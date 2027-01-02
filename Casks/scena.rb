# frozen_string_literal: true

cask "scena" do
  version "0.3.1"
  sha256 "31ed6e2428b8dc869f18c127cf83b40459cc157313fb195c653425a263debc01"

  url "https://github.com/xiaolai/scena/releases/download/v#{version}/Scena-#{version}.dmg"
  name "Scena"
  desc "Native multi-platform modular media player and streaming stage"
  homepage "https://github.com/xiaolai/scena"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Scena.app"
  binary "#{appdir}/Scena.app/Contents/MacOS/scena"

  uninstall quit: "com.scenaplayer.app"

  zap trash: [
    "~/Library/Application Support/Scena",
    "~/Library/Caches/com.scenaplayer.app",
    "~/Library/Preferences/com.scenaplayer.app.plist",
    "~/Library/Saved Application State/com.scenaplayer.app.savedState",
  ]
end
