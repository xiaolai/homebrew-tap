# frozen_string_literal: true

cask "tonus" do
  version "1.1.0"
  sha256 "1f2860f732600e5c7c396171ef7d64c7cfa47cd29961b31a6ebad42b098b9901"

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
