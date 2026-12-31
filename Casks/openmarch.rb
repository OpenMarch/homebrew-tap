cask "openmarch" do
  arch arm: "arm64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "12e66c33e4aa0c05f3de632df4d4d98343b9b4890b05d31971180b579e41a128",
         intel: "671a7193a7a0aa851700a5f3697fffbdddc88999141c3f102c7d7e7b7c3dca49"

  url "https://github.com/OpenMarch/OpenMarch/releases/download/v#{version}/OpenMarch-macos-#{arch}.dmg"
  name "OpenMarch"
  desc "Drill writing software for marching bands"
  homepage "https://openmarch.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "OpenMarch.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.openmarch.app.sfl*",
    "~/Library/Application Support/OpenMarch",
    "~/Library/Caches/@openmarchdesktop-updater",
    "~/Library/Caches/com.openmarch.app",
    "~/Library/Caches/com.openmarch.app.ShipIt",
    "~/Library/HTTPStorages/com.openmarch.app",
    "~/Library/Preferences/ByHost/com.openmarch.app.ShipIt.*.plist",
    "~/Library/Preferences/com.openmarch.app.plist",
    "~/Library/Saved Application State/com.openmarch.app.savedState",
  ]
end
