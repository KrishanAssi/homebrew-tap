cask "diskfox" do
  version "1.4.16"
  sha256 "01ceb90c2b62db6d4ad3ae0a11869c8da68b7bd5a58684496af25c75aa0ce216"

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
