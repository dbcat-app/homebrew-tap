cask "dbcat" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.1"
  sha256 arm:   "9a2786580966de9504f5c7d3c9d8329fd9b7579bd4ef6d18e33d160aee47d7c7",
         intel: "8f3a8a3a38e70e2a9857779ff86638f077e2107e4548a323b4cc78583349f3c8"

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
