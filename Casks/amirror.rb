# frozen_string_literal: true

cask "amirror" do
  version "1.7.0"
  sha256 "a40164100ed447c3edb114370dcaab21b14f8481cc09da74fbf95cb63fa28848"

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
