# Homebrew cask for Apollo Live (called DUE until 1.5.0). Install: brew tap joe-433/due && brew trust joe-433/due && brew install --cask apollo-live
# The release script in the (private) source repository fills in version and sha256 on every release.
cask "apollo-live" do
  version "1.12.0"
  sha256 "9af9fdebbaee67ef0f0c15adfc7ab3ea01ac160dbf9af23a53593df68ec9e2af"

  url "https://github.com/Joe-433/homebrew-due/releases/download/v#{version}/Apollo-Live-#{version}.dmg"
  name "Apollo Live"
  desc "Sends what a customer just asked on a call to Apollo with one press"
  homepage "https://github.com/Joe-433/homebrew-due"

  # Apollo Live updates itself from GitHub Releases (a pop-up offers each new version).
  auto_updates true
  depends_on macos: :tahoe

  app "Apollo Live.app"

  uninstall quit: "io.github.joe-433.due"

  zap trash: [
    "~/Library/Preferences/io.github.joe-433.due.plist",
    "~/Library/Caches/DUE",
    "~/Library/Logs/DUE.log",
    "~/Library/Logs/DUE-engine.log",
  ]

  caveats <<~EOS
    Open Apollo Live from Applications. Its setup window walks you through the Apollo API key and the
    microphone and system-audio permissions. If macOS says Apollo Live can't be opened, go to
    System Settings > Privacy & Security and click "Open Anyway" (once).
  EOS
end
