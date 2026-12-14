# frozen_string_literal: true

cask "amirror" do
  version "1.8.2"
  sha256 "49ff7725ec8d0c705dbb2c83fa6a1b4d6c78508e62c17d7c1bc6dcd5421001c7"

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
