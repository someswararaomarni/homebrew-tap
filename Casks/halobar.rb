cask "halobar" do
  version "1.7.1"
  sha256 "998433fc31631fa35776d4bd44ef7d21f9ad91dcd847a4c44fe285edd279019b"

  url "https://github.com/someswararaomarni/HaloBar/releases/download/v#{version}/HaloBar-#{version}.zip"
  name "HaloBar"
  desc "Menu bar controls for Samsung Galaxy Buds and Realme/OnePlus earbuds"
  homepage "https://github.com/someswararaomarni/HaloBar"

  depends_on macos: :sonoma

  app "HaloBar.app"

  # The app is ad-hoc signed (no paid Apple Developer ID), so clear the download quarantine.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/HaloBar.app"]
  end

  uninstall quit: "app.halobar.HaloBar"

  zap trash: [
    "~/Library/Preferences/app.halobar.HaloBar.plist",
    "~/Library/Application Support/HaloBar",
    "~/Library/Logs/HaloBar.log",
  ]
end
