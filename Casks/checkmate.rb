cask "checkmate" do
  version "0.12.0"
  sha256 "9d2be1c1d17fb85d72b4bb4a716cfd739bf112427f8bebcaf8fb5dd9c58cd3c6"

  url "https://github.com/xiaolai/checkmate/releases/download/v#{version}/Checkmate-#{version}.dmg"
  name "Checkmate"
  desc "Native chess practice and offline narrated lessons"
  homepage "https://github.com/xiaolai/checkmate"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Checkmate.app"

  zap trash: [
    "~/Library/Application Support/com.lixiaolai.checkmate",
    "~/.codex/skills/checkmate-companion",
  ]
end
