# frozen_string_literal: true

cask "amirror" do
  version "1.8.8"
  sha256 "179103cd37208a13e19dbf732b0ec914f796bbd79c2758093a5c531badecfe42"

  url "https://github.com/xiaolai/amirror/releases/download/v#{version}/amirror-#{version}.zip"
  name "aMirror"
  desc "Mirror and control Android devices over USB or Wi-Fi"
  homepage "https://github.com/xiaolai/amirror"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "aMirror.app"
end
