# frozen_string_literal: true

cask "tonus" do
  version "1.0.3"
  sha256 "f3f73ab4e52b0ef7ed197f5d04b5aead421eaf7637e050daa7e697386e25e3c4"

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
