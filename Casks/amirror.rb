cask "amirror" do
  version "1.6.4"
  sha256 "b9330fd397b4bcb1e541c45e8c77f291ff87cb449b14c39c401c977ede8154e1"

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
