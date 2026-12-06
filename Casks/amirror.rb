# frozen_string_literal: true

cask "amirror" do
  version "1.6.13"
  sha256 "8da795ff0d66b46e8bb8fa9608a0a30e5b2a4afbcee8ea28deb5cd6e41dedeb8"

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
