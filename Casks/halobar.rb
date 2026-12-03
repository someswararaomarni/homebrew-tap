cask "halobar" do
  version "1.7.0"
  sha256 "13a96fbb248f583e56a655323f0e6ff3b5f98b50ed933b213249f57f7dd290d4"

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
