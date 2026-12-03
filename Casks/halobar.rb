cask "halobar" do
  version "1.7.1"
  sha256 "998433fc31631fa35776d4bd44ef7d21f9ad91dcd847a4c44fe285edd279019b"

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
