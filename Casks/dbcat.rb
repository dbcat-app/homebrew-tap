cask "dbcat" do
  arch arm: "arm64", intel: "x86_64"

  version "0.15.1"
  sha256 arm:   "d6c5c5d8d8c50f740982f6e391e6218ffff608b6fa3388dd5fedd07aeaf079b3",
         intel: "4b29f2d7e82bacc8dcc8a47ec5c65e460113bbb94e48aed34bdfa218ec10fad4"

  url "https://github.com/dbcat-app/dbcat/releases/download/v#{version}/DbCat-#{version}-#{arch}.dmg"
  name "DbCat"
  desc "Native database client"
  homepage "https://dbcat.app/"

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
