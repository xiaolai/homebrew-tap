cask "amirror" do
  version "1.6.6"
  sha256 "e928355f8205bcfc08f064b1d4712433a95d398d1902a8e2ae232f1ef69f92ee"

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
