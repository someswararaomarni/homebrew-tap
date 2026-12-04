cask "halobar" do
  version "1.7.2"
  sha256 "91de81ab71fe59bd09867569489ee6fa03021838bac35d458aa8bece38c33c8e"

  url "https://github.com/someswararaomarni/HaloBar/releases/download/v#{version}/HaloBar-#{version}.zip"
  name "HaloBar"
  desc "Menu bar controls for earbuds and headphones"
  homepage "https://github.com/someswararaomarni/HaloBar"

  depends_on macos: :sonoma

  app "HaloBar.app"

  # The app is ad-hoc signed (no paid Apple Developer ID), so Gatekeeper would block the quarantined copy.
  # Homebrew's postflight_steps has no step for this yet, so this stays a postflight block.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/HaloBar.app"]
  end

  uninstall quit: "app.halobar.HaloBar"

  zap trash: [
    "~/Library/Application Support/HaloBar",
    "~/Library/Logs/HaloBar.log",
    "~/Library/Preferences/app.halobar.HaloBar.plist",
  ]
end
