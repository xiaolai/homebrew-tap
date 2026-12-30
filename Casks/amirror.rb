# frozen_string_literal: true

cask "amirror" do
  version "1.8.3"
  sha256 "e9c3950894efba71d8f2bf9c7767966478f73c19aff7b947ea683593a67e8e26"

  url "https://github.com/xiaolai/amirror/releases/download/v#{version}/amirror-#{version}.zip"
  name "amirror"
  desc "Mirror and control Android devices over USB or Wi-Fi"
  homepage "https://github.com/xiaolai/amirror"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "amirror.app"
end
