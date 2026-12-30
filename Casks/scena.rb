# frozen_string_literal: true

cask "scena" do
  version "0.1.3"
  sha256 "625f0f2402a2e5487b1942b8b23eb365238570af5bda7c0e976761d29be338fd"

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
  depends_on formula: "mpv"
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
