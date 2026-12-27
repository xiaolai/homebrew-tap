# frozen_string_literal: true

cask "tonus" do
  version "1.0.1"
  sha256 "ee52e67ece3af3a6e8e6f715c12b80683b33e57bf8a6b9484fe3830519d7c241"

  url "https://github.com/xiaolai/tonus/releases/download/v#{version}/Tonus-#{version}.dmg"
  name "Tonus"
  desc "Native multi-platform chromatic tuner, metronome, chord & rhythm studio"
  homepage "https://github.com/xiaolai/tonus"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Tonus.app"

  zap trash: [
    "~/Library/Application Support/Tonus",
    "~/Library/Caches/com.lixiaolai.tonus",
    "~/Library/Preferences/com.lixiaolai.tonus.plist",
  ]
end
