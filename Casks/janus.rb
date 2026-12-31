cask "janus" do
  version "0.2.1,3"
  sha256 "919ad52acb72972c4b565f6ec8c5f3c603366b45e9a22357799db266647c28ac"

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
  depends_on macos: :sonoma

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
