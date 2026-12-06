# frozen_string_literal: true

cask "amirror" do
  version "1.7.2"
  sha256 "306a63ebbfd376ea220891929be441b5100ebac9703eacf68198809a82d09fb2"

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
