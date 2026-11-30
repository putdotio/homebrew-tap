cask "putio-sync-desktop" do
  version "1.3.0"
  sha256 "af13a7022c17df4267c3ec2213c5fce0aeedc7d2695c5e811e6b47b3abfd6616"

  url "https://github.com/putdotio/putio-sync-desktop/releases/download/v#{version}/Putio-Sync-#{version}-universal.dmg"
  name "Putio Sync"
  desc "Menubar app that syncs a local folder with put.io"
  homepage "https://github.com/putdotio/putio-sync-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "Putio Sync.app"

  zap trash: [
    "~/Library/Application Support/putio-sync-desktop",
    "~/Library/Logs/Putio Sync",
    "~/Library/Preferences/io.put.sync.desktop.plist",
  ]
end
