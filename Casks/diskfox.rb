cask "diskfox" do
  version "1.4.18"
  sha256 "9098b8aa41b1c1ed0e9121049db556d82e67e38be89cd850da9bf3beb55fb6cd"

  url "https://diskfox.app/downloads/DiskFox-#{version}.dmg"
  name "DiskFox"
  desc "Disk space analyser that tracks what grew and when"
  homepage "https://diskfox.app/"

  livecheck do
    url "https://diskfox.app/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "DiskFox.app"

  uninstall launchctl: "app.diskfox.DiskFox.helper",
            quit:      "app.diskfox.DiskFox"

  zap trash: [
    "~/Library/Application Support/DiskFox",
    "~/Library/Caches/app.diskfox.DiskFox",
    "~/Library/HTTPStorages/app.diskfox.DiskFox",
    "~/Library/Preferences/app.diskfox.DiskFox.plist",
  ]
end
