# frozen_string_literal: true

cask "amirror" do
  version "1.8.5"
  sha256 "35ca35c04eccf4e293ae3bc33ce990453772321c5453db73de268fb7057d490e"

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
