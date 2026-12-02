cask "budsbar" do
  version "1.3.0"
  sha256 "354e2733b8cb814837e19927dbf595727cb426771f79f3f756db8a12b1b2a4b3"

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
