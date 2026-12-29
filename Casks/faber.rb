cask "faber" do
  version "0.5.15,29"
  sha256 "11221a89373d7c5f68968f25279a4e4335071fd23379ff5ac82432a041231ef4"

  url "https://github.com/xiaolai/faber/releases/download/v#{version.csv.first}-build.#{version.csv.second}/Faber-#{version.csv.first}-arm64.dmg"
  name "Faber Review"
  desc "Review workbench for app previews, design audits and icons"
  homepage "https://github.com/xiaolai/faber"

  livecheck do
    url "https://github.com/xiaolai/faber/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Faber.app"
  binary "#{appdir}/Faber.app/Contents/Helpers/faber", target: "faber"
  binary "#{appdir}/Faber.app/Contents/Helpers/faberd", target: "faberd"

  uninstall launchctl: [
              "review.faber.daemon",
              "review.faber.radar",
              "com.lixiaolai.faber.daemon",
              "com.lixiaolai.faber.radar",
            ],
            quit:      [
              "review.faber.app",
              "com.lixiaolai.faber.macOS",
            ]

  zap trash: [
    "~/Library/Application Support/review.faber.app",
    "~/Library/Caches/review.faber.app",
    "~/Library/Preferences/review.faber.app.plist",
    "~/Library/Saved Application State/review.faber.app.savedState",
    "~/Library/Application Support/com.lixiaolai.faber.macOS",
    "~/Library/Caches/com.lixiaolai.faber.macOS",
    "~/Library/Preferences/com.lixiaolai.faber.macOS.plist",
    "~/Library/Saved Application State/com.lixiaolai.faber.macOS.savedState",
  ]
end
