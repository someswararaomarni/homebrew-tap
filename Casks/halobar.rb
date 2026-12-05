cask "halobar" do
  version "1.8.0"
  sha256 "9569c1dc676a1cddca12db45d7d25e0e378dbfcd0119b1dff7a59d53a563112e"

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
