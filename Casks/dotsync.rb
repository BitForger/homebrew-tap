cask "dotsync" do
  version "27.3.1"
  sha256 "1bfbdf791cb2848302244ddecf9aab9c8a64f674129eb9065e46ba09eea0679a"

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
