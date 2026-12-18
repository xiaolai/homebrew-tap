# frozen_string_literal: true

cask "faber" do
  version "0.3.2"
  sha256 "3c3cc170dc25f6f4ebf843743e5caa230259e612df88b9d92c2f90135028d6e0"

  url "https://github.com/xiaolai/faber/releases/download/v#{version}/Faber-#{version}-arm64.dmg",
      verified: "github.com/xiaolai/faber/"
  name "Faber"
  desc "Cross-platform UI verification, live VM workbench, and 7-OS conformance studio"
  homepage "https://github.com/xiaolai/faber"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Faber.app"
  binary "#{appdir}/Faber.app/Contents/Helpers/faber"
  binary "#{appdir}/Faber.app/Contents/Helpers/faberd"

  uninstall launchctl: "com.lixiaolai.faber.daemon",
            quit:      "com.lixiaolai.faber.macOS"

  zap trash: [
    "~/Library/Application Support/com.lixiaolai.faber.macOS",
    "~/Library/Caches/com.lixiaolai.faber.macOS",
    "~/Library/Preferences/com.lixiaolai.faber.macOS.plist",
    "~/Library/Saved Application State/com.lixiaolai.faber.macOS.savedState",
  ]
end
