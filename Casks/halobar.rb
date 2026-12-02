cask "halobar" do
  version "1.4.1"
  sha256 "24badb104a79be9c1b730f48a288f88da2135fc31e10a21be0ec66dcca298ca3"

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
  ]
end
