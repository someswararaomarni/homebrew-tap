cask "budsbar" do
  version "1.0.0"
  sha256 "87e87894bc6b6696742deb8c4302f3928fc45e3ffbccc7d6d37c4f507593778c"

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
