cask "amirror" do
  version "1.6.3"
  sha256 "8d941306e1c3982dfadbb04693f3e26059e7535f3bbe6d83782ca94e82c91232"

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
