# frozen_string_literal: true

cask "amirror" do
  version "1.6.11"
  sha256 "3a4ace98ffa4390f0d973dc6756584aee2c44314ebe4f61c9769d92a96b2d161"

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
