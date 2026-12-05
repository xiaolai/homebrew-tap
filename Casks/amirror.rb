cask "amirror" do
  version "1.6.9"
  sha256 "19b7e748f64968251671490c3303bcd34d5ee981e7c7097f43d4ff91ddfbc13d"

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
