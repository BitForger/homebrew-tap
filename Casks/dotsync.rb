cask "dotsync" do
  version "27.4"
  sha256 "44a5516a84d331e8525faa10c256280ee2f462f8906f9e82eada43c65935d254"

  url "https://github.com/BitForger/dotsync/releases/download/v#{version}/DotSync-#{version}.zip"
  name "DotSync"
  desc "Menu bar app that syncs config files between Macs through iCloud Drive"
  homepage "https://github.com/BitForger/dotsync"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "dotsync.app"

  uninstall quit: "dev.bitforger.dotsync"

  # The DotSync folder in iCloud Drive is left alone: other Macs still use it.
  zap trash: [
    "~/Library/Application Support/DotSync",
    "~/Library/Caches/dev.bitforger.dotsync",
    "~/Library/HTTPStorages/dev.bitforger.dotsync",
    "~/Library/Preferences/dev.bitforger.dotsync.plist",
  ]
end
