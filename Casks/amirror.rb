# frozen_string_literal: true

cask "amirror" do
  version "1.8.1"
  sha256 "76d636ce358320fa2c0236dbf0088529ca4275bf0b72fe1a770869c5cdf21694"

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
