# frozen_string_literal: true

cask "amirror" do
  version "1.8.6"
  sha256 "3bab46e478a2244a5813490fea9c5d8efa5af439ec1f81ac68048a3419f1f839"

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
