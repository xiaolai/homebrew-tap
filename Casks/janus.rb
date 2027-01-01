cask "janus" do
  version "0.4.0,5"
  sha256 "1e6c45a82eba1a8f6e3bc14124309082c345b731b5e45ce1f97aaf0825f45a88"

  url "https://github.com/xiaolai/janus/releases/download/v#{version.csv.first}/JanusHost-#{version.csv.first}-macos-arm64.dmg",
      verified: "github.com/xiaolai/janus/"
  name "Janus"
  desc "Standalone Swift 6 macOS multi-agent TCC permission broker"
  homepage "https://github.com/xiaolai/janus"

  livecheck do
    url "https://github.com/xiaolai/janus/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "JanusHost.app"
  binary "#{appdir}/JanusHost.app/Contents/Helpers/janus", target: "janus"
  binary "#{appdir}/JanusHost.app/Contents/Helpers/janus-mcp", target: "janus-mcp"
  binary "#{appdir}/JanusHost.app/Contents/Helpers/janus-launcher", target: "janus-launcher"

  uninstall launchctl: [
              "com.lixiaolai.janus.host",
              "com.lixiaolai.janus.launcher",
            ],
            quit:      "com.lixiaolai.janus.host"

  zap trash: [
    "~/Library/Application Support/Janus",
    "~/Library/Caches/com.lixiaolai.janus.host",
    "~/Library/Preferences/com.lixiaolai.janus.host.plist",
  ]
end
