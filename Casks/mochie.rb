cask "mochie" do
  version "0.2.0"
  sha256 "3ddb462240e23b12b1f1585e46e079e9f4a71facaa9e17377b4e9a70a37040de"

  url "https://mochie.cn/downloads/Mochie-#{version}.dmg"
  name "Mochie"
  desc "Local-first offline dictionary, voice dictation, and bilingual coach"
  homepage "https://mochie.cn/"

  livecheck do
    url "https://mochie.cn/downloads/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :tahoe

  app "Mochie.app"

  uninstall quit: [
    "im.mochie.app",
    "im.mochie.app.inputmethod",
  ]

  zap trash: [
    "~/Library/Application Support/im.mochie.app",
    "~/Library/Application Support/Mochie Coach v3",
    "~/Library/Caches/im.mochie.app",
    "~/Library/Preferences/im.mochie.app.plist",
    "~/Library/Saved Application State/im.mochie.app.savedState",
  ]
end
