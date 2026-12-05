cask "amirror" do
  version "1.6.2"
  sha256 "5fa719b0e210d91c15e081e26c17d8f8d0c72384cfbaaf916da3a06e9d99bb99"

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
