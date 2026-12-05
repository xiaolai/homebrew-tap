cask "amirror" do
  version "1.6.5"
  sha256 "8ead3bff22f5ae845a84c5d1f4b676d1e31ea428384ced41a1a2c5bca1d1d307"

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
