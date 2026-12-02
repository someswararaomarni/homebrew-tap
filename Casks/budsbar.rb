cask "budsbar" do
  version "1.2.0"
  sha256 "1f40f18bdaae806b23820a6f8d7668923902e56d32f5bc53707f89755bfe2f39"

  url "https://github.com/someswararaomarni/BudsBar/releases/download/v#{version}/BudsBar-#{version}.zip"
  name "BudsBar"
  desc "Menu bar controls for Samsung Galaxy Buds and Realme/OnePlus earbuds"
  homepage "https://github.com/someswararaomarni/BudsBar"

  depends_on macos: ">= :sonoma"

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
