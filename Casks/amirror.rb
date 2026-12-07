# frozen_string_literal: true

cask "amirror" do
  version "1.8.0"
  sha256 "8c476cafc0b3a7dfff17eee8d7e40526d5f26cb949f8aad4e6a9474b80cdc6a4"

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
