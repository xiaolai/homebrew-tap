# frozen_string_literal: true

cask "amirror" do
  version "1.6.12"
  sha256 "4af6bd36b85c1b15eb7fd1d7ae058d33c888c6a6559317f4f429b806afd626f7"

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
