# frozen_string_literal: true

cask "faber" do
  version "0.3.2"
  sha256 "fe3f154dfe9d41acaab1dacd0b3f098e679abeceedaf6338bb25c46b2849b667"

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
