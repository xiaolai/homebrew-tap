# frozen_string_literal: true

cask "amirror" do
  version "1.7.1"
  sha256 "95c41cc4c8fee1b0879cbb9f2a64ac55db4b79005334c0ed71447f7d75ec7c74"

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
