cask "amirror" do
  version "1.6.8"
  sha256 "37d551e4a273378b3fa36a14f6eeb8061fb5913948fe02e34e2df28e741fa231"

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
