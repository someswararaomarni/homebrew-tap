cask "budsbar" do
  version "1.3.0"
  sha256 "4d4bc218bd1f99473e2c20a0926f0fc7482368029e3df735af3749138b71d3c2"

  url "https://github.com/someswararaomarni/BudsBar/releases/download/v#{version}/BudsBar-#{version}.zip"
  name "BudsBar"
  desc "Menu bar controls for Samsung Galaxy Buds and Realme/OnePlus earbuds"
  homepage "https://github.com/someswararaomarni/BudsBar"

  depends_on macos: :sonoma

  app "BudsBar.app"

  # The app is ad-hoc signed (no paid Apple Developer ID), so clear the download quarantine.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/BudsBar.app"]
  end

  uninstall quit: "app.budsbar.BudsBar"

  zap trash: [
    "~/Library/Preferences/app.budsbar.BudsBar.plist",
  ]
end
