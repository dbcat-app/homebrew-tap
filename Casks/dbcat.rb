cask "dbcat" do
  arch arm: "arm64", intel: "x86_64"

  version "0.14.1"
  sha256 arm:   "2a073b64bb27f90f4e13f5dcbf6034972b6e1ea3d03dd0300845838d7169fdad",
         intel: "bb75e04337c107ab72a37f3ae02ebc479300c85b96566de08cd1aa34dc6e5a7a"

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
