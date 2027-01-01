cask "openmarch" do
  arch arm: "arm64", intel: "x64"

  version "0.2.3"
  sha256 arm:   "45c94357ef01962bb8b28945f7ac68825728b9627a5477199123d01c0e404d9a",
         intel: "34a2bff176d3c8a4ef338902e9c295e57483c6e35cee0c63a63cb486b59a0957"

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
