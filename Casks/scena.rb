# frozen_string_literal: true

cask "scena" do
  version "0.1.0"
  sha256 "69de9394178af585aebe1eb2b085ee2f836fe6482dd2a929a1802fd43570352c"

  url "https://github.com/xiaolai/scena/releases/download/v#{version}/Scena-#{version}.dmg"
  name "Scena"
  desc "Native multi-platform modular media player and streaming stage"
  homepage "https://github.com/xiaolai/scena"

  livecheck do
    url :url
    strategy :github_latest
  end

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
