# frozen_string_literal: true

cask "tonus" do
  version "1.0.0"
  sha256 "7244f2f73f10ab7d7899bb15b02a90860a0d6db0923a90e40c67280ccdbc6a57"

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
