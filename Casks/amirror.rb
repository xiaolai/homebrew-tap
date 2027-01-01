# frozen_string_literal: true

cask "amirror" do
  version "1.8.7"
  sha256 "5d4adc6ab7916448be2f8b7acccab345b30a4f19f7f3cc4c73c1f3db1883ae13"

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
