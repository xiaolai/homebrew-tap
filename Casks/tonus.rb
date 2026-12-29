# frozen_string_literal: true

cask "tonus" do
  version "1.0.4"
  sha256 "3dd80c5f40676e57c27a9e8c1d8276b98d24473242c425b19d0b74081cf142bb"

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
