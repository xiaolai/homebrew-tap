# frozen_string_literal: true

cask "amirror" do
  version "1.8.4"
  sha256 "334de7058600ae8971379e7b29f4dde5f6077fc48ae9549947b5d673f9d02615"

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
