cask "dbcat" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.0"
  sha256 arm:   "239782dca95e595dda6cf8968f73f67a7835b6e69a6e344d7d3ddedeb9c50861",
         intel: "cfd2fbc7e36bdcf6e8f03288a7f1b6b56c45d75cae56454cdcae78c28ceeb808"

  url "https://github.com/dbcat-app/dbcat/releases/download/v#{version}/DbCat-#{version}-#{arch}.dmg"
  name "DbCat"
  desc "Native database client"
  homepage "https://dbcat.forzens.com/"

  livecheck do
    url "https://dbcat-app.github.io/dbcat/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "DbCat.app"

  zap trash: [
    "~/Library/Application Support/DbCat",
    "~/Library/Caches/com.forzen.dbcat",
    "~/Library/HTTPStorages/com.forzen.dbcat",
    "~/Library/Logs/DbCat",
    "~/Library/Preferences/com.forzen.dbcat.plist",
    "~/Library/Saved Application State/com.forzen.dbcat.savedState",
  ]
end
